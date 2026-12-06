import 'dart:async';

import 'package:flutter_gemma/flutter_gemma.dart';
import 'package:flutter_gemma_mediapipe/flutter_gemma_mediapipe.dart';
import 'package:shop_mate/core/debug/agent_log.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/core/llm/model_file_checker.dart';
import 'package:shop_mate/core/result/result.dart';

/// Context window (prompt + answer, in tokens) given to the model.
const _kContextTokens = 1536;

/// Cap on generated tokens per answer. The MediaPipe `.task` runtime ignores
/// it today, so the prompt also asks for short answers.
const _kMaxAnswerTokens = 256;

/// Real on-device [LlmEngine]: Gemma 3 1B IT int4 run by MediaPipe through
/// `flutter_gemma`. The model file is copied to the phone by hand (see the
/// setup screen), never bundled or downloaded.
///
/// Never logs prompts or answers, only sizes and backends.
class GemmaLlmEngine implements LlmEngine {
  GemmaLlmEngine(this._checker);

  final ModelFileChecker _checker;

  InferenceModel? _model;
  InferenceModelSession? _session;
  // The running generate call, and the end of the last one (see generate).
  _Call? _call;
  Future<void> _idle = Future.value();

  static bool _pluginReady = false;

  @override
  bool get isLoaded => _model != null;

  Future<void>? _loading;

  // Overlapping calls (a double-tapped Retry) share one load.
  @override
  Future<void> load({void Function(double progress)? onProgress}) =>
      _loading ??= _load(onProgress).whenComplete(() => _loading = null);

  Future<void> _load(void Function(double progress)? onProgress) async {
    if (_model != null) return;
    appLog('[GemmaLlmEngine.load] start');
    try {
      final path = switch (await _checker.check()) {
        Success(:final value) when value.sizeBytes != null => value.path,
        Success() => throw StateError('Model file is missing'),
        Failure(:final failure) => throw StateError(failure.message),
      };
      if (!_pluginReady) {
        await FlutterGemma.initialize(
          inferenceEngines: [const MediaPipeEngine()],
        );
        _pluginReady = true;
      }
      // Registers the file in the plugin; the file is used in place, not
      // copied. Progress comes as 0-100. The step after it (creating the
      // model) reports none, so 100 is not forwarded: the bar stays
      // indeterminate instead of sitting full while the model loads.
      await FlutterGemma.installModel(
        modelType: ModelType.gemmaIt,
      ).fromFile(path).withProgress((percent) {
        if (percent < 100) onProgress?.call(percent / 100);
      }).install();
      _model = await _createModel();
      appLog('[GemmaLlmEngine.load] done backend=${_model?.activeBackend}');
    } on Object catch (e, s) {
      // The caller (ModelSetupCubit) reports it; log here without the stack.
      appLog('[GemmaLlmEngine.load] failed', error: e, stackTrace: s);
      rethrow;
    }
  }

  /// GPU first, CPU when the GPU can't run the model.
  Future<InferenceModel> _createModel() async {
    try {
      return await FlutterGemma.getActiveModel(
        maxTokens: _kContextTokens,
        preferredBackend: PreferredBackend.gpu,
      );
    } on Object catch (e, s) {
      appLog(
        '[GemmaLlmEngine.load] gpu failed, using cpu',
        error: e,
        stackTrace: s,
      );
      return FlutterGemma.getActiveModel(
        maxTokens: _kContextTokens,
        preferredBackend: PreferredBackend.cpu,
      );
    }
  }

  @override
  Stream<String> generate(String prompt) async* {
    final model = _model;
    if (model == null) throw StateError('Model is not loaded');
    final call = _call = _Call();
    // A native session close is global, so the previous call must be fully
    // closed before this one creates its session.
    final previous = _idle;
    final finished = Completer<void>();
    _idle = finished.future;
    appLog('[GemmaLlmEngine.generate] start chars=${prompt.length}');
    InferenceModelSession? session;
    try {
      await previous;
      if (call.cancelled) return;
      // Stateless: one fresh session per call, history is in the prompt.
      session = _session = await model.createSession(
        temperature: 0.2,
        topK: 40,
        maxOutputTokens: _kMaxAnswerTokens,
      );
      if (call.cancelled) return;
      await session.addQueryChunk(Message.text(text: prompt, isUser: true));
      if (call.cancelled) return;
      await for (final chunk in session.getResponseAsync()) {
        if (call.cancelled) break;
        yield chunk;
      }
    } finally {
      if (identical(_session, session)) _session = null;
      if (session != null) await _closeSession(session);
      finished.complete();
    }
  }

  @override
  Future<void> cancel() async {
    _call?.cancelled = true;
    appLog('[GemmaLlmEngine.cancel]');
    try {
      await _session?.stopGeneration();
    } on Object catch (e, s) {
      appLog('[GemmaLlmEngine.cancel] stop failed', error: e, stackTrace: s);
    }
  }

  @override
  Future<void> dispose() async {
    final session = _session;
    _session = null;
    if (session != null) await _closeSession(session);
    final model = _model;
    _model = null;
    try {
      await model?.close();
    } on Object catch (e, s) {
      appLog('[GemmaLlmEngine.dispose] close failed', error: e, stackTrace: s);
    }
  }

  Future<void> _closeSession(InferenceModelSession session) async {
    try {
      await session.close();
    } on Object catch (e, s) {
      appLog(
        '[GemmaLlmEngine.generate] session close failed',
        error: e,
        stackTrace: s,
      );
    }
  }
}

/// Cancel flag of one `generate` call, so a later call can't reset it.
class _Call {
  bool cancelled = false;
}
