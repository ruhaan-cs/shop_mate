part of 'model_setup_cubit.dart';

@freezed
sealed class ModelSetupState with _$ModelSetupState {
  /// Looking for the file. Also the initial state.
  const factory ModelSetupState.checking() = ModelChecking;

  /// No file at the expected path.
  const factory ModelSetupState.missing(ModelFile file) = ModelMissing;

  /// A file is there but its size is not [kModelExpectedBytes].
  const factory ModelSetupState.incomplete(ModelFile file) = ModelIncomplete;

  /// The file is right and waits for the user to load it.
  const factory ModelSetupState.found(ModelFile file) = ModelFound;

  /// Loading into memory. [progress] is 0 to 1, null when unknown.
  const factory ModelSetupState.loading(
    ModelFile file, {
    double? progress,
  }) = ModelLoading;

  /// The engine is loaded; the chat can start.
  const factory ModelSetupState.ready() = ModelReady;

  /// The engine failed to load (usually not enough memory).
  const factory ModelSetupState.loadFailed(ModelFile file) = ModelLoadFailed;

  /// The file check itself failed.
  const factory ModelSetupState.failure(AppFailure failure) = ModelFailure;
}
