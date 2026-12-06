import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shop_mate/core/debug/agent_log.dart';
import 'package:shop_mate/core/debug/error_reporter.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/core/llm/model_file.dart';
import 'package:shop_mate/core/llm/model_file_checker.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/core/state/safe_run.dart';

part 'model_setup_cubit.freezed.dart';
part 'model_setup_state.dart';

/// Gets the model ready: finds the file, checks its size, loads the engine.
class ModelSetupCubit extends Cubit<ModelSetupState>
    with SafeRun<ModelSetupState> {
  ModelSetupCubit(this._engine, this._checker)
    : super(const ModelSetupState.checking());

  final LlmEngine _engine;
  final ModelFileChecker _checker;

  /// Looks for the model file. Also the Re-check action and the app-resume
  /// check. Does nothing while the model is loading.
  Future<void> check() => safeRun(
    '[ModelSetupCubit.check]',
    onError: ModelSetupState.failure,
    () async {
      appLog('[ModelSetupCubit.check] start');
      if (state is ModelLoading) return;
      if (_engine.isLoaded) {
        emit(const ModelSetupState.ready());
        return;
      }
      if (state is! ModelChecking) emit(const ModelSetupState.checking());
      final result = await _checker.check();
      if (isClosed) return;
      switch (result) {
        case Success(:final value):
          emit(switch (value.sizeBytes) {
            null => ModelSetupState.missing(value),
            kModelExpectedBytes => ModelSetupState.found(value),
            _ => ModelSetupState.incomplete(value),
          });
        case Failure(:final failure):
          appLog('[ModelSetupCubit.check] failed: ${failure.message}');
          emit(ModelSetupState.failure(failure));
      }
    },
  );

  /// Loads the model into memory. Also the Retry action after a load error.
  Future<void> load() => safeRun(
    '[ModelSetupCubit.load]',
    onError: ModelSetupState.failure,
    () async {
      appLog('[ModelSetupCubit.load] start');
      final ModelFile file;
      switch (state) {
        case ModelFound(file: final f) || ModelLoadFailed(file: final f):
          file = f;
        default:
          return;
      }
      emit(ModelSetupState.loading(file));
      try {
        await _engine.load(
          onProgress: (progress) {
            if (!isClosed) {
              emit(ModelSetupState.loading(file, progress: progress));
            }
          },
        );
      } on Object catch (e, s) {
        reportError(e, s, reason: '[ModelSetupCubit.load] engine failed');
        if (!isClosed) emit(ModelSetupState.loadFailed(file));
        return;
      }
      if (!isClosed) emit(const ModelSetupState.ready());
    },
  );
}
