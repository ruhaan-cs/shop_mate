import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/result/result.dart';

class _MockDio extends Mock implements Dio {}

Response<List<dynamic>> _response(List<dynamic> body) => Response(
  requestOptions: RequestOptions(path: '/products'),
  statusCode: 200,
  data: body,
);

List<dynamic> _fixtureBody() {
  final raw = File('assets/mock_api/get_products.json').readAsStringSync();
  final fixture = jsonDecode(raw) as Map<String, dynamic>;
  return fixture['body'] as List<dynamic>;
}

void main() {
  late _MockDio dio;
  late CatalogRepository repository;

  setUp(() {
    dio = _MockDio();
    repository = CatalogRepository(dio);
  });

  void stubProducts(List<dynamic> body) {
    when(
      () => dio.get<List<dynamic>>('/products'),
    ).thenAnswer((_) async => _response(body));
  }

  group('getAll', () {
    test('maps the fixture to 30 products', () async {
      stubProducts(_fixtureBody());

      final result = await repository.getAll();

      expect(
        result,
        isA<Success<List<Product>>>().having(
          (s) => s.value.length,
          'length',
          30,
        ),
      );
    });

    test('returns Failure when the fixture is malformed', () async {
      stubProducts([
        {'id': 'P001', 'name': 'Broken', 'category': 'toys'},
      ]);

      final result = await repository.getAll();

      expect(result, isA<Failure<List<Product>>>());
    });

    test('does not request again after a success', () async {
      stubProducts(_fixtureBody());

      await repository.getAll();
      await repository.getAll();

      verify(() => dio.get<List<dynamic>>('/products')).called(1);
    });

    test('does not cache a failure', () async {
      stubProducts([
        {'id': 'P001'},
      ]);
      await repository.getAll();
      stubProducts(_fixtureBody());

      final result = await repository.getAll();

      expect(result, isA<Success<List<Product>>>());
    });
  });

  group('byId', () {
    test('returns the product with that id', () async {
      stubProducts(_fixtureBody());

      final result = await repository.byId('P001');

      expect(
        result,
        isA<Success<Product>>().having(
          (s) => s.value.priceCents,
          'priceCents',
          1200,
        ),
      );
    });

    test('returns Failure for an unknown id', () async {
      stubProducts(_fixtureBody());

      final result = await repository.byId('nope');

      expect(result, isA<Failure<Product>>());
    });
  });
}
