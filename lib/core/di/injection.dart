import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/env/env.dart';
import 'package:shop_mate/core/llm/fake_llm_engine.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/core/llm/model_file_checker.dart';
import 'package:shop_mate/core/network/auth_interceptor.dart';
import 'package:shop_mate/core/network/dio_client.dart';
import 'package:shop_mate/core/storage/token_storage.dart';

final GetIt getIt = GetIt.instance;

/// Registers app-wide services. Cubits are not registered here: pages create
/// them with `BlocProvider(create: (_) => XCubit(getIt()))`.
void configureDependencies() {
  getIt
    ..registerLazySingleton(TokenStorage.new)
    ..registerLazySingleton(() => AuthInterceptor(storage: getIt()))
    ..registerLazySingleton<Dio>(() => createDio(authInterceptor: getIt()))
    ..registerLazySingleton<LlmEngine>(
      () => switch (Env.llmEngine) {
        LlmEngineKind.fake => FakeLlmEngine(),
        LlmEngineKind.gemma => throw UnimplementedError(
          'GemmaLlmEngine is not built yet (assistant task 6). '
          'Run with LLM_ENGINE=fake.',
        ),
      },
    )
    ..registerLazySingleton(ModelFileChecker.new)
    // Repositories go below, one line each:
    ..registerLazySingleton(() => CatalogRepository(getIt()));
}
