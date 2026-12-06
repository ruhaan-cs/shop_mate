import 'package:bloc/bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/bootstrap.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/llm/fake_llm_engine.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/features/assistant/cubit/chat_cubit.dart';
import 'package:shop_mate/features/assistant/data/models/chat_message.dart';

import '../../../helpers/helpers.dart';

class MockCatalogRepository extends Mock implements CatalogRepository {}

class MockLlmEngine extends Mock implements LlmEngine {}

Matcher _lastMessage({
  required MessageStatus status,
  String? text,
  Matcher? products,
}) => isA<ChatState>().having(
  (s) => s.messages.last,
  'last message',
  isA<ChatMessage>()
      .having((m) => m.status, 'status', status)
      .having((m) => m.text, 'text', text ?? anything)
      .having((m) => m.products, 'products', products ?? anything),
);

void main() {
  late MockCatalogRepository repository;

  setUp(() {
    repository = MockCatalogRepository();
    when(
      () => repository.getAll(),
    ).thenAnswer((_) async => const Success(fixtureProducts));
  });

  group('ChatCubit.send', () {
    blocTest<ChatCubit, ChatState>(
      'emits streaming, then done with the full text, cards and tok/s',
      build: () => ChatCubit(
        FakeLlmEngine(wordDelay: Duration.zero, answer: 'Try [[P003]] now'),
        repository,
      ),
      act: (cubit) => cubit.send('  lunchbox for school  '),
      expect: () => [
        _lastMessage(status: MessageStatus.streaming, text: ''),
        _lastMessage(status: MessageStatus.streaming, text: 'Try '),
        // The other chunks arrive within one emit interval: batched.
        _lastMessage(
          status: MessageStatus.done,
          text: 'Try [[P003]] now',
          products: hasLength(1),
        ),
      ],
      verify: (cubit) {
        final messages = cubit.state.messages;
        expect(messages.first.isUser, isTrue);
        expect(messages.first.text, 'lunchbox for school');
        expect(messages.last.products.single.id, 'P003');
        expect(messages.last.tokensPerSecond, greaterThan(0));
        expect(cubit.state.isGenerating, isFalse);
      },
    );

    test('batches many chunks into far fewer emissions and keeps the '
        'final text complete', () async {
      final words = List.generate(200, (i) => 'w$i');
      final cubit = ChatCubit(
        FakeLlmEngine(wordDelay: Duration.zero, answer: words.join(' ')),
        repository,
      );
      addTearDown(cubit.close);
      final emissions = <ChatState>[];
      final subscription = cubit.stream.listen(emissions.add);
      addTearDown(subscription.cancel);

      await cubit.send('lunchbox');

      expect(emissions.length, lessThan(20));
      final last = cubit.state.messages.last;
      expect(last.status, MessageStatus.done);
      expect(last.text, words.join(' '));
    });

    test('keeps the partial text and ends as stopped after stop()', () async {
      final cubit = ChatCubit(
        FakeLlmEngine(
          wordDelay: const Duration(milliseconds: 20),
          answer: 'one two three four five',
        ),
        repository,
      );
      addTearDown(cubit.close);

      final sending = cubit.send('lunchbox');
      await cubit.stream.firstWhere((s) => s.messages.last.text == 'one ');
      await cubit.stop();
      await sending;

      final last = cubit.state.messages.last;
      expect(last.status, MessageStatus.stopped);
      expect(last.text, 'one ');
      expect(cubit.state.isGenerating, isFalse);
    });

    blocTest<ChatCubit, ChatState>(
      'ends in an error state when the engine throws',
      build: () => ChatCubit(
        FakeLlmEngine(
          wordDelay: Duration.zero,
          generateError: Exception('boom'),
        ),
        repository,
      ),
      act: (cubit) => cubit.send('lunchbox'),
      verify: (cubit) {
        final last = cubit.state.messages.last;
        expect(last.status, MessageStatus.error);
        expect(last.failure, isA<UnknownFailure>());
        expect(cubit.state.isGenerating, isFalse);
      },
    );

    test('never logs the question or the answer text', () async {
      final logs = <String>[];
      final originalDebugPrint = debugPrint;
      final originalObserver = Bloc.observer;
      debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');
      Bloc.observer = const AppBlocObserver();
      addTearDown(() {
        debugPrint = originalDebugPrint;
        Bloc.observer = originalObserver;
      });
      final cubit = ChatCubit(
        FakeLlmEngine(
          wordDelay: Duration.zero,
          answer: 'Secretanswer [[P003]] and more',
        ),
        repository,
      );
      addTearDown(cubit.close);

      await cubit.send('secretquestion lunchbox for school');
      await cubit.send('asdfgh secretnomatch');

      expect(logs, isNotEmpty);
      final all = logs.join('\n').toLowerCase();
      expect(all, isNot(contains('secretquestion')));
      expect(all, isNot(contains('secretanswer')));
      expect(all, isNot(contains('secretnomatch')));
      expect(all, isNot(contains('lunchbox for school')));
    });

    test('answers with the fixed reply and skips the engine when nothing '
        'matches', () async {
      final engine = MockLlmEngine();
      final cubit = ChatCubit(engine, repository);
      addTearDown(cubit.close);

      await cubit.send('asdfgh');

      final last = cubit.state.messages.last;
      expect(last.status, MessageStatus.noMatch);
      expect(last.products, isEmpty);
      verifyNever(() => engine.generate(any()));
    });
  });
}
