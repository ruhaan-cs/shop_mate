import 'package:dio/dio.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/debug/agent_log.dart';
import 'package:shop_mate/core/network/api_guard.dart';
import 'package:shop_mate/core/result/result.dart';

/// Reads the product catalog. The list is kept in memory after the first
/// success; failures are not cached.
class CatalogRepository {
  CatalogRepository(this._dio);

  final Dio _dio;
  List<Product>? _cache;

  Future<Result<List<Product>>> getAll() async {
    final cached = _cache;
    if (cached != null) return Success(cached);
    appLog('[CatalogRepository] getAll');
    final result = await guard(() async {
      final res = await _dio.get<List<dynamic>>('/products');
      return [
        for (final item in res.data ?? const <dynamic>[])
          Product.fromJson(item as Map<String, dynamic>),
      ];
    });
    if (result case Success(:final value)) _cache = value;
    return result;
  }

  Future<Result<Product>> byId(String id) async {
    appLog('[CatalogRepository] byId $id');
    return switch (await getAll()) {
      Success(:final value) => switch (value.where((p) => p.id == id)) {
        final matches when matches.isNotEmpty => Success(matches.first),
        _ => Failure(UnknownFailure('Product $id not found')),
      },
      Failure(:final failure) => Failure(failure),
    };
  }
}
