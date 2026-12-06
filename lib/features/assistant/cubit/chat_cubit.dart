import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/debug/agent_log.dart';
import 'package:shop_mate/core/debug/error_reporter.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/core/state/safe_run.dart';
import 'package:shop_mate/features/assistant/data/answer_parser.dart';
import 'package:shop_mate/features/assistant/data/models/chat_message.dart';
import 'package:shop_mate/features/assistant/data/prompt_builder.dart';
import 'package:shop_mate/features/assistant/data/retriever.dart';

part 'chat_cubit.freezed.dart';
part 'chat_state.dart';

/// Longest question `send` accepts.
const kMaxQuestionLength = 300;

/// Streamed text reaches the UI at most this often (the first chunk is
/// immediate); the rest is flushed when the answer ends or is stopped.
const _kEmitInterval = Duration(milliseconds: 50);

/// Runs the assistant pipeline: retrieve products, build the prompt, stream
/// the engine's answer, turn `[[ID]]` tokens into catalog cards. History
/// lives in memory only.
class ChatCubit extends Cubit<ChatState> with SafeRun<ChatState> {
  ChatCubit(this._engine, this._catalog) : super(const ChatState());

  final LlmEngine _engine;
  final CatalogRepository _catalog;

  static const _retriever = Retriever();
  static const _promptBuilder = PromptBuilder();

  // Bumped by every send and stop, so a stream that was stopped can't write
  // into a newer answer.
  int _run = 0;

  // Text of the answer being streamed. Ahead of the state between emits.
  final _answer = StringBuffer();

  /// Asks [text]. Ignored when empty, over [kMaxQuestionLength] characters
  /// or while an answer is streaming.
  Future<void> send(String text) => safeRun(
    '[ChatCubit.send]',
    onError: _failedState,
    () async {
      final question = text.trim();
      appLog('[ChatCubit.send] chars=${question.length}');
      if (question.isEmpty ||
          question.length > kMaxQuestionLength ||
          state.isGenerating) {
        return;
      }
      final history = _history();
      final run = ++_run;
      _answer.clear();
      emit(
        ChatState(
          messages: [
            ...state.messages,
            ChatMessage(text: question, isUser: true),
            const ChatMessage(
              text: '',
              isUser: false,
              status: MessageStatus.streaming,
            ),
          ],
        ),
      );

      final List<Product> catalog;
      switch (await _catalog.getAll()) {
        case Success(:final value):
          catalog = value;
        case Failure(:final failure):
          appLog('[ChatCubit.send] catalog failed: ${failure.message}');
          if (isClosed || run != _run) return;
          _updateLast(
            (m) => m.copyWith(status: MessageStatus.error, failure: failure),
          );
          return;
      }
      if (isClosed || run != _run) return;

      final products = _retriever.retrieve(question, catalog);
      if (products.isEmpty) {
        appLog('[ChatCubit.send] products=0, engine skipped');
        _updateLast((m) => m.copyWith(status: MessageStatus.noMatch));
        return;
      }

      appLog('[ChatCubit.send] products=${products.length}');
      final prompt = _promptBuilder.build(
        question: question,
        products: products,
        history: history,
      );
      await _stream(prompt, catalog, run);
    },
  );

  /// Stops the running answer and keeps the text that arrived.
  Future<void> stop() => safeRun(
    '[ChatCubit.stop]',
    onError: _failedState,
    () async {
      appLog('[ChatCubit.stop]');
      if (!state.isGenerating) return;
      _run++;
      _updateLast(
        (m) =>
            m.copyWith(text: _answerOr(m.text), status: MessageStatus.stopped),
      );
      await _engine.cancel();
    },
  );

  Future<void> _stream(String prompt, List<Product> catalog, int run) async {
    final clock = Stopwatch();
    final sinceEmit = Stopwatch();
    var chunks = 0;
    try {
      await for (final chunk in _engine.generate(prompt)) {
        if (isClosed || run != _run) return;
        if (chunks == 0) clock.start();
        chunks++;
        _answer.write(chunk);
        if (chunks == 1 || sinceEmit.elapsed >= _kEmitInterval) {
          sinceEmit
            ..reset()
            ..start();
          _updateLast((m) => m.copyWith(text: _answer.toString()));
        }
      }
    } on Object catch (e, s) {
      // Stopping can make the engine throw while its stream winds down. That
      // is expected: it must not touch a newer answer or be reported.
      if (isClosed || run != _run) {
        appLog('[ChatCubit.send] stale stream ended', error: e, stackTrace: s);
        return;
      }
      rethrow;
    }
    final text = _answer;
    if (isClosed || run != _run) return;

    final parsed = AnswerParser.parse(text.toString(), catalog);
    if (parsed.unknownIds.isNotEmpty) {
      appLog('[ChatCubit.send] dropped unknown ids ${parsed.unknownIds}');
    }
    final seconds = clock.elapsedMicroseconds / Duration.microsecondsPerSecond;
    final tokensPerSecond = chunks / (seconds > 0 ? seconds : 1e-6);
    appLog(
      '[ChatCubit.send] done chunks=$chunks '
      'tokPerSec=${tokensPerSecond.toStringAsFixed(1)}',
    );
    _updateLast(
      (m) => m.copyWith(
        text: text.toString(),
        status: MessageStatus.done,
        products: parsed.products,
        tokensPerSecond: tokensPerSecond,
      ),
    );
  }

  /// Earlier messages as prompt turns. Messages with no text (no match,
  /// failed before the first chunk) are left out.
  List<ChatTurn> _history() => [
    for (final m in state.messages)
      if (m.text.isNotEmpty) ChatTurn(isUser: m.isUser, text: m.text),
  ];

  ChatState _failedState(AppFailure failure) {
    final messages = state.messages;
    if (!state.isGenerating) return state;
    return ChatState(
      messages: [
        ...messages.take(messages.length - 1),
        messages.last.copyWith(
          text: _answerOr(messages.last.text),
          status: MessageStatus.error,
          failure: failure,
        ),
      ],
    );
  }

  /// The streamed text including chunks not emitted yet, or [fallback] when
  /// nothing was streamed.
  String _answerOr(String fallback) =>
      _answer.isEmpty ? fallback : _answer.toString();

  void _updateLast(ChatMessage Function(ChatMessage last) update) {
    final messages = state.messages;
    if (messages.isEmpty) return;
    emit(
      ChatState(
        messages: [
          ...messages.take(messages.length - 1),
          update(messages.last),
        ],
      ),
    );
  }

  @override
  Future<void> close() async {
    _run++;
    if (state.isGenerating) {
      try {
        await _engine.cancel();
      } on Object catch (e, s) {
        reportError(e, s, reason: '[ChatCubit.close] cancel failed');
      }
    }
    return super.close();
  }
}
