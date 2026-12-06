part of 'catalog_cubit.dart';

@freezed
sealed class CatalogState with _$CatalogState {
  const factory CatalogState.initial() = CatalogInitial;
  const factory CatalogState.loading() = CatalogLoading;
  const factory CatalogState.success(
    List<Product> products, {
    Category? selected,
  }) = CatalogSuccess;
  const factory CatalogState.failure(AppFailure failure) = CatalogFailure;
}
