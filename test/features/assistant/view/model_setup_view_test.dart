import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/core/llm/model_file.dart';
import 'package:shop_mate/core/llm/model_file_checker.dart';
import 'package:shop_mate/core/result/app_failure.dart';
import 'package:shop_mate/features/assistant/cubit/model_setup_cubit.dart';
import 'package:shop_mate/features/assistant/view/model_setup_view.dart';

import '../../../helpers/helpers.dart';

class MockModelSetupCubit extends MockCubit<ModelSetupState>
    implements ModelSetupCubit {}

void main() {
  late MockModelSetupCubit cubit;

  const path = '/docs/$kModelFileName';
  ModelFile file([int? bytes]) =>
      ModelFile(path: path, bundleId: 'com.example.app', sizeBytes: bytes);

  setUp(() {
    cubit = MockModelSetupCubit();
    when(() => cubit.check()).thenAnswer((_) async {});
    when(() => cubit.load()).thenAnswer((_) async {});
  });

  Future<void> pumpState(WidgetTester tester, ModelSetupState state) async {
    whenListen(
      cubit,
      const Stream<ModelSetupState>.empty(),
      initialState: state,
    );
    await tester.pumpApp(
      BlocProvider<ModelSetupCubit>.value(
        value: cubit,
        child: const Scaffold(body: ModelSetupView()),
      ),
    );
  }

  Finder status(String text) => find.byWidgetPredicate(
    (w) => w is Text && w.key == const Key('model_status') && w.data == text,
  );

  group('ModelSetupView', () {
    testWidgets('missing shows the path and both copy instructions', (
      tester,
    ) async {
      await pumpState(tester, ModelSetupState.missing(file()));

      expect(find.byKey(const Key('model_setup_page')), findsOneWidget);
      expect(status('Model file not found'), findsOneWidget);
      expect(find.text(path), findsOneWidget);
      expect(find.textContaining('Files tab'), findsOneWidget);
      expect(
        find.textContaining('xcrun devicectl device copy to'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('model_load_button')), findsNothing);

      await tester.tap(find.byKey(const Key('model_recheck_button')));
      verify(() => cubit.check()).called(1);
    });

    testWidgets('incomplete shows the sizes and no Load button', (
      tester,
    ) async {
      await pumpState(tester, ModelSetupState.incomplete(file(1000)));

      expect(
        status('File incomplete: 1000 of $kModelExpectedBytes bytes'),
        findsOneWidget,
      );
      expect(find.byKey(const Key('model_load_button')), findsNothing);
    });

    testWidgets('found shows an enabled Load button that loads', (
      tester,
    ) async {
      await pumpState(tester, ModelSetupState.found(file(kModelExpectedBytes)));

      expect(status('Model file found'), findsOneWidget);
      await tester.tap(find.byKey(const Key('model_load_button')));
      verify(() => cubit.load()).called(1);
    });

    testWidgets('loading shows progress and disables the Load button', (
      tester,
    ) async {
      await pumpState(
        tester,
        ModelSetupState.loading(file(kModelExpectedBytes), progress: 0.4),
      );

      expect(status('Loading the model…'), findsOneWidget);
      final bar = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bar.value, 0.4);
      final button = tester.widget<FilledButton>(
        find.byKey(const Key('model_load_button')),
      );
      expect(button.onPressed, isNull);
    });

    testWidgets('loading without progress is indeterminate', (tester) async {
      await pumpState(
        tester,
        ModelSetupState.loading(file(kModelExpectedBytes)),
      );

      final bar = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bar.value, isNull);
    });

    testWidgets('ready shows the ready status', (tester) async {
      await pumpState(tester, const ModelSetupState.ready());

      expect(status('Model ready'), findsOneWidget);
    });

    testWidgets('load error explains the memory need and retries', (
      tester,
    ) async {
      await pumpState(
        tester,
        ModelSetupState.loadFailed(file(kModelExpectedBytes)),
      );

      expect(find.textContaining('1.5 GB'), findsOneWidget);
      await tester.tap(find.byKey(const Key('model_load_button')));
      verify(() => cubit.load()).called(1);
    });

    testWidgets('checking shows a progress indicator', (tester) async {
      await pumpState(tester, const ModelSetupState.checking());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('a failed check shows the error with retry', (tester) async {
      await pumpState(tester, const ModelSetupState.failure(UnknownFailure()));

      expect(find.text('Something went wrong. Try again.'), findsOneWidget);
      await tester.tap(find.byKey(const Key('error_retry')));
      verify(() => cubit.check()).called(1);
    });
  });
}
