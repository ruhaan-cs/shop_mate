import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/catalog/category.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/debug/agent_log.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/core/state/safe_run.dart';

part 'catalog_cubit.freezed.dart';
part 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> with SafeRun<CatalogState> {
  CatalogCubit(this._repository) : super(const CatalogState.initial());

  final CatalogRepository _repository;
  List<Product> _all = const [];

  /// Loads the catalog. Also the retry action of the error state.
  Future<void> load() => safeRun(
    '[CatalogCubit.load]',
    onError: CatalogState.failure,
    () async {
      appLog('[CatalogCubit.load] start');
      emit(const CatalogState.loading());
      final result = await _repository.getAll();
      if (isClosed) return;
      switch (result) {
        case Success(:final value):
          _all = value;
          emit(CatalogState.success(value));
        case Failure(:final failure):
          appLog('[CatalogCubit.load] failed: ${failure.message}');
          emit(CatalogState.failure(failure));
      }
    },
  );

  /// Filters the loaded catalog to [category]; null shows every product.
  void select(Category? category) {
    if (isClosed || state is! CatalogSuccess) return;
    appLog('[CatalogCubit.select] ${category?.name ?? 'all'}');
    emit(
      CatalogState.success(
        category == null
            ? _all
            : _all.where((p) => p.category == category).toList(),
        selected: category,
      ),
    );
  }
}
