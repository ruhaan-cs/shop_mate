/// An LLM that answers a prompt on the device. Implementations:
/// `GemmaLlmEngine` (real) and `FakeLlmEngine` (canned, for dev and tests).
abstract interface class LlmEngine {
  /// True once the model is loaded and [generate] can run.
  bool get isLoaded;

  /// Loads the model. [onProgress] gets values from 0 to 1 when the engine
  /// can tell; engines that can't never call it.
  Future<void> load({void Function(double progress)? onProgress});

  /// Streams the answer to [prompt] as text chunks.
  Stream<String> generate(String prompt);

  /// Stops the running [generate]; its stream then ends normally.
  Future<void> cancel();

  Future<void> dispose();
}
