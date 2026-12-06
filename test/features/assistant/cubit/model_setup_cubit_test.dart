import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/core/llm/model_file.dart';
import 'package:shop_mate/core/llm/model_file_checker.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/features/assistant/cubit/model_setup_cubit.dart';

class MockModelFileChecker extends Mock implements ModelFileChecker {}

class MockLlmEngine extends Mock implements LlmEngine {}

void main() {
  late MockModelFileChecker checker;
  late MockLlmEngine engine;

  ModelFile fileWithSize(int? bytes) => ModelFile(
    path: '/docs/$kModelFileName',
    bundleId: 'com.example.app',
    sizeBytes: bytes,
  );

  void stubFile(int? bytes) => when(
    () => checker.check(),
  ).thenAnswer((_) async => Success(fileWithSize(bytes)));

  setUp(() {
    checker = MockModelFileChecker();
    engine = MockLlmEngine();
    when(() => engine.isLoaded).thenReturn(false);
    when(
      () => engine.load(onProgress: any(named: 'onProgress')),
    ).thenAnswer((_) async {});
  });

  group('ModelSetupCubit.check', () {
    blocTest<ModelSetupCubit, ModelSetupState>(
      'emits [missing] with the path when the file is missing',
      setUp: () => stubFile(null),
      build: () => ModelSetupCubit(engine, checker),
      act: (cubit) => cubit.check(),
      expect: () => [
        ModelSetupState.missing(fileWithSize(null)),
      ],
    );

    blocTest<ModelSetupCubit, ModelSetupState>(
      'emits [incomplete] when the size does not match',
      setUp: () => stubFile(1000),
      build: () => ModelSetupCubit(engine, checker),
      act: (cubit) => cubit.check(),
      expect: () => [
        ModelSetupState.incomplete(fileWithSize(1000)),
      ],
    );
  });

  group('ModelSetupCubit.load', () {
    blocTest<ModelSetupCubit, ModelSetupState>(
      'emits [found, loading, ready] when the model loads',
      setUp: () => stubFile(kModelExpectedBytes),
      build: () => ModelSetupCubit(engine, checker),
      act: (cubit) async {
        await cubit.check();
        await cubit.load();
      },
      expect: () => [
        ModelSetupState.found(fileWithSize(kModelExpectedBytes)),
        ModelSetupState.loading(fileWithSize(kModelExpectedBytes)),
        const ModelSetupState.ready(),
      ],
    );
  });
}
