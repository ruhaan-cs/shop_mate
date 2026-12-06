part of 'product_detail_cubit.dart';

@freezed
sealed class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState.initial() = ProductDetailInitial;
  const factory ProductDetailState.loading() = ProductDetailLoading;
  const factory ProductDetailState.success(Product product) =
      ProductDetailSuccess;
  const factory ProductDetailState.failure(AppFailure failure) =
      ProductDetailFailure;
}
