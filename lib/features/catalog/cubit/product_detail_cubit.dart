import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/debug/agent_log.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/core/state/safe_run.dart';

part 'product_detail_cubit.freezed.dart';
part 'product_detail_state.dart';

class ProductDetailCubit extends Cubit<ProductDetailState>
    with SafeRun<ProductDetailState> {
  ProductDetailCubit(this._repository, this._id)
    : super(const ProductDetailState.initial());

  final CatalogRepository _repository;
  final String _id;

  /// Loads the product. Also the retry action of the error state.
  Future<void> load() => safeRun(
    '[ProductDetailCubit.load]',
    onError: ProductDetailState.failure,
    () async {
      appLog('[ProductDetailCubit.load] start $_id');
      emit(const ProductDetailState.loading());
      final result = await _repository.byId(_id);
      if (isClosed) return;
      switch (result) {
        case Success(:final value):
          emit(ProductDetailState.success(value));
        case Failure(:final failure):
          appLog('[ProductDetailCubit.load] failed: ${failure.message}');
          emit(ProductDetailState.failure(failure));
      }
    },
  );
}
