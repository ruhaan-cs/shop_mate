import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shop_mate/core/catalog/category.dart';

part 'product.freezed.dart';
part 'product.g.dart';

@freezed
abstract class Product with _$Product {
  const factory Product({
    required String id,
    required String name,
    required Category category,
    required int priceCents,
    required String description,
    required List<String> tags,
  }) = _Product;

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}
