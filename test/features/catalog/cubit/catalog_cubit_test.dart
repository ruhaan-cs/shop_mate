import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/catalog/category.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/features/catalog/cubit/catalog_cubit.dart';

class MockCatalogRepository extends Mock implements CatalogRepository {}

void main() {
  const products = [
    Product(
      id: 'P001',
      name: 'Insulated Lunchbox',
      category: Category.kitchen,
      priceCents: 1200,
      description: 'Keeps lunch cold.',
      tags: ['lunch'],
    ),
  ];

  late MockCatalogRepository repository;

  setUp(() => repository = MockCatalogRepository());

  group('CatalogCubit.select', () {
    const mixed = [
      Product(
        id: 'P001',
        name: 'Insulated Lunchbox',
        category: Category.kitchen,
        priceCents: 1200,
        description: 'Keeps lunch cold.',
        tags: ['lunch'],
      ),
      Product(
        id: 'P002',
        name: 'Kids Backpack',
        category: Category.kids,
        priceCents: 3550,
        description: 'Fits a school day.',
        tags: ['school'],
      ),
    ];

    setUp(
      () => when(
        () => repository.getAll(),
      ).thenAnswer((_) async => const Success(mixed)),
    );

    blocTest<CatalogCubit, CatalogState>(
      'emits only the products of the selected category',
      build: () => CatalogCubit(repository),
      act: (cubit) async {
        await cubit.load();
        cubit.select(Category.kitchen);
      },
      expect: () => [
        const CatalogState.loading(),
        const CatalogState.success(mixed),
        CatalogState.success([mixed.first], selected: Category.kitchen),
      ],
    );

    blocTest<CatalogCubit, CatalogState>(
      'emits the full list again when the selection is cleared',
      build: () => CatalogCubit(repository),
      act: (cubit) async {
        await cubit.load();
        cubit
          ..select(Category.kitchen)
          ..select(null);
      },
      expect: () => [
        const CatalogState.loading(),
        const CatalogState.success(mixed),
        CatalogState.success([mixed.first], selected: Category.kitchen),
        const CatalogState.success(mixed),
      ],
    );

    blocTest<CatalogCubit, CatalogState>(
      'ignores a selection before the catalog has loaded',
      build: () => CatalogCubit(repository),
      act: (cubit) => cubit.select(Category.kitchen),
      expect: () => <CatalogState>[],
    );
  });

  group('CatalogCubit.load', () {
    blocTest<CatalogCubit, CatalogState>(
      'emits [loading, success] when the catalog loads',
      setUp: () => when(
        () => repository.getAll(),
      ).thenAnswer((_) async => const Success(products)),
      build: () => CatalogCubit(repository),
      act: (cubit) => cubit.load(),
      expect: () => [
        const CatalogState.loading(),
        const CatalogState.success(products),
      ],
    );

    blocTest<CatalogCubit, CatalogState>(
      'emits [loading, failure] when the repository fails',
      setUp: () => when(
        () => repository.getAll(),
      ).thenAnswer((_) async => const Failure(NetworkFailure())),
      build: () => CatalogCubit(repository),
      act: (cubit) => cubit.load(),
      expect: () => [
        const CatalogState.loading(),
        const CatalogState.failure(NetworkFailure()),
      ],
    );

    blocTest<CatalogCubit, CatalogState>(
      'emits [loading, success] when load is retried after a failure',
      setUp: () {
        var calls = 0;
        when(() => repository.getAll()).thenAnswer(
          (_) async => ++calls == 1
              ? const Failure(NetworkFailure())
              : const Success(products),
        );
      },
      build: () => CatalogCubit(repository),
      act: (cubit) async {
        await cubit.load();
        await cubit.load();
      },
      expect: () => [
        const CatalogState.loading(),
        const CatalogState.failure(NetworkFailure()),
        const CatalogState.loading(),
        const CatalogState.success(products),
      ],
    );
  });
}
