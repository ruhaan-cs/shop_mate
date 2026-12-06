import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/features/assistant/cubit/chat_cubit.dart';
import 'package:shop_mate/features/assistant/data/models/chat_message.dart';
import 'package:shop_mate/features/assistant/view/chat_view.dart';

import '../../../helpers/helpers.dart';

class MockChatCubit extends MockCubit<ChatState> implements ChatCubit {}

void main() {
  late MockChatCubit cubit;

  setUp(() {
    cubit = MockChatCubit();
    when(() => cubit.send(any())).thenAnswer((_) async {});
    when(() => cubit.stop()).thenAnswer((_) async {});
  });

  Future<void> pumpView(WidgetTester tester) => tester.pumpApp(
    BlocProvider<ChatCubit>.value(
      value: cubit,
      child: const Scaffold(body: ChatView()),
    ),
  );

  const question = ChatMessage(text: 'lunchbox for school', isUser: true);

  group('ChatView', () {
    testWidgets('sends the typed question and clears the input', (
      tester,
    ) async {
      whenListen(
        cubit,
        const Stream<ChatState>.empty(),
        initialState: const ChatState(),
      );
      await pumpView(tester);

      await tester.enterText(find.byKey(const Key('chat_input')), 'lunchbox');
      await tester.tap(find.byKey(const Key('chat_send')));
      await tester.pump();

      verify(() => cubit.send('lunchbox')).called(1);
      expect(find.text('lunchbox'), findsNothing);
    });

    testWidgets('shows the streaming text without ids, then the final '
        'message with cards and the badge', (tester) async {
      final states = StreamController<ChatState>();
      addTearDown(states.close);
      whenListen(cubit, states.stream, initialState: const ChatState());
      await pumpView(tester);

      states.add(
        const ChatState(
          messages: [
            question,
            ChatMessage(
              text: 'Try [[P003]] or [[P0',
              isUser: false,
              status: MessageStatus.streaming,
            ),
          ],
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('chat_message_1')), findsOneWidget);
      expect(find.textContaining('Try'), findsOneWidget);
      expect(find.textContaining('[['), findsNothing);
      expect(find.byKey(const Key('product_card_P003')), findsNothing);

      states.add(
        ChatState(
          messages: [
            question,
            ChatMessage(
              text: 'Try [[P003]] now',
              isUser: false,
              products: [fixtureProducts[2]],
              tokensPerSecond: 12.34,
            ),
          ],
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('product_card_P003')), findsOneWidget);
      expect(find.text('Stainless Steel Lunchbox'), findsOneWidget);
      expect(find.text(r'$24.00'), findsOneWidget);
      expect(find.text('on-device · 12.3 tok/s'), findsOneWidget);
      expect(find.byKey(const Key('tokens_per_sec_badge')), findsOneWidget);
    });

    testWidgets('shows Stop only while generating', (tester) async {
      final states = StreamController<ChatState>();
      addTearDown(states.close);
      whenListen(cubit, states.stream, initialState: const ChatState());
      await pumpView(tester);

      expect(find.byKey(const Key('chat_stop')), findsNothing);
      expect(find.byKey(const Key('chat_send')), findsOneWidget);

      states.add(
        const ChatState(
          messages: [
            question,
            ChatMessage(
              text: '',
              isUser: false,
              status: MessageStatus.streaming,
            ),
          ],
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('chat_stop')), findsOneWidget);
      expect(find.byKey(const Key('chat_send')), findsNothing);

      await tester.tap(find.byKey(const Key('chat_stop')));
      verify(() => cubit.stop()).called(1);

      states.add(
        const ChatState(
          messages: [
            question,
            ChatMessage(
              text: 'Try',
              isUser: false,
              status: MessageStatus.stopped,
            ),
          ],
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('chat_stop')), findsNothing);
      expect(find.byKey(const Key('chat_send')), findsOneWidget);
    });

    testWidgets('sends the starter question when a chip is tapped', (
      tester,
    ) async {
      whenListen(
        cubit,
        const Stream<ChatState>.empty(),
        initialState: const ChatState(),
      );
      await pumpView(tester);

      expect(find.byKey(const Key('starter_chip_0')), findsOneWidget);
      expect(find.byKey(const Key('starter_chip_1')), findsOneWidget);
      expect(find.byKey(const Key('starter_chip_2')), findsOneWidget);

      await tester.tap(find.byKey(const Key('starter_chip_0')));
      await tester.pump();

      verify(() => cubit.send('A lunchbox for school')).called(1);
    });

    testWidgets('hides the starter chips once there are messages', (
      tester,
    ) async {
      whenListen(
        cubit,
        const Stream<ChatState>.empty(),
        initialState: const ChatState(messages: [question]),
      );
      await pumpView(tester);

      expect(find.byKey(const Key('starter_chip_0')), findsNothing);
    });

    testWidgets('does not overflow at 1.5x text scale', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      tester.view.physicalSize = const Size(390, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      whenListen(
        cubit,
        const Stream<ChatState>.empty(),
        initialState: ChatState(
          messages: [
            const ChatMessage(
              text: 'a long question about a cheap lunchbox for school',
              isUser: true,
            ),
            ChatMessage(
              text:
                  'Here are some options: [[P001]] and [[P003]]. '
                  'Tap a card for details.',
              isUser: false,
              products: [fixtureProducts[0], fixtureProducts[2]],
              tokensPerSecond: 25,
            ),
          ],
        ),
      );

      await pumpView(tester);

      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('product_card_P003')), findsOneWidget);
    });
  });
}
