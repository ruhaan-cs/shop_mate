// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Product _$ProductFromJson(Map<String, dynamic> json) => _Product(
  id: json['id'] as String,
  name: json['name'] as String,
  category: $enumDecode(_$CategoryEnumMap, json['category']),
  priceCents: (json['priceCents'] as num).toInt(),
  description: json['description'] as String,
  tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$ProductToJson(_Product instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'category': _$CategoryEnumMap[instance.category]!,
  'priceCents': instance.priceCents,
  'description': instance.description,
  'tags': instance.tags,
};

const _$CategoryEnumMap = {
  Category.kitchen: 'kitchen',
  Category.kids: 'kids',
  Category.home: 'home',
  Category.outdoor: 'outdoor',
  Category.tech: 'tech',
};
