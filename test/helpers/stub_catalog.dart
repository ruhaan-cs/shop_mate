import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/di/injection.dart';
import 'package:shop_mate/core/result/result.dart';

class _MockCatalogRepository extends Mock implements CatalogRepository {}

/// Registers an empty-catalog repository in get_it for tests that build the
/// real `CatalogPage` (Home). Unregisters it when the test ends.
void stubCatalogRepository() {
  final repository = _MockCatalogRepository();
  when(
    repository.getAll,
  ).thenAnswer((_) async => const Success(<Product>[]));
  getIt.registerSingleton<CatalogRepository>(repository);
  addTearDown(getIt.reset);
}
