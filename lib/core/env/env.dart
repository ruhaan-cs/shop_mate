enum Flavor { development, staging, production }

/// Which `LlmEngine` the app uses (`LLM_ENGINE` in `env/<flavor>.json`).
enum LlmEngineKind { fake, gemma }

/// Build-time config from `--dart-define-from-file=env/<flavor>.json`.
///
/// Everything here ships inside the app binary. Never put secrets here.
abstract final class Env {
  static const apiBaseUrl = String.fromEnvironment('API_BASE_URL');

  /// Development and staging only (production never mocks, even if the flag
  /// is set): answer requests from `assets/mock_api/`.
  static const useMockApi = bool.fromEnvironment('USE_MOCK_API');

  static const _llmEngine = String.fromEnvironment(
    'LLM_ENGINE',
    defaultValue: 'fake',
  );

  static LlmEngineKind get llmEngine => LlmEngineKind.values.byName(_llmEngine);

  static const _flavor = String.fromEnvironment(
    'FLAVOR',
    defaultValue: 'development',
  );

  static Flavor get flavor => Flavor.values.byName(_flavor);

  static bool get isDevelopment => flavor == Flavor.development;

  static bool get isProduction => flavor == Flavor.production;
}
