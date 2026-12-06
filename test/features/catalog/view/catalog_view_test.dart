import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/core/catalog/catalog_repository.dart';
import 'package:shop_mate/core/catalog/category.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/result/result.dart';
import 'package:shop_mate/features/catalog/cubit/catalog_cubit.dart';
import 'package:shop_mate/features/catalog/view/catalog_view.dart';

import '../../../helpers/helpers.dart';

class MockCatalogRepository extends Mock implements CatalogRepository {}

class MockCatalogCubit extends MockCubit<CatalogState>
    implements CatalogCubit {}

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
    Product(
      id: 'P002',
      name: 'Kids Backpack',
      category: Category.kids,
      priceCents: 3550,
      description: 'Fits a school day.',
      tags: ['school'],
    ),
  ];

  late MockCatalogCubit cubit;

  setUp(() => cubit = MockCatalogCubit());

  Future<void> pumpView(WidgetTester tester, CatalogState state) {
    when(() => cubit.state).thenReturn(state);
    return tester.pumpApp(
      BlocProvider<CatalogCubit>.value(
        value: cubit,
        child: const Scaffold(body: CatalogView()),
      ),
    );
  }

  group('CatalogView', () {
    testWidgets('renders a tile with name, price and category per product', (
      tester,
    ) async {
      await pumpView(tester, const CatalogState.success(products));

      expect(find.byKey(const Key('catalog_list')), findsOneWidget);
      expect(find.byKey(const Key('product_tile_P001')), findsOneWidget);
      expect(find.text('Insulated Lunchbox'), findsOneWidget);
      expect(find.text(r'$12.00'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const Key('product_tile_P001')),
          matching: find.text('Kitchen'),
        ),
        findsOneWidget,
      );
      expect(find.byKey(const Key('product_tile_P002')), findsOneWidget);
      expect(find.text(r'$35.50'), findsOneWidget);
    });

    testWidgets('shows a spinner while loading', (tester) async {
      await pumpView(tester, const CatalogState.loading());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows the empty state when there are no products', (
      tester,
    ) async {
      await pumpView(tester, const CatalogState.success([]));

      expect(find.text('No products yet'), findsOneWidget);
    });

    testWidgets('error state retry calls load', (tester) async {
      when(() => cubit.load()).thenAnswer((_) async {});
      await pumpView(tester, const CatalogState.failure(NetworkFailure()));

      await tester.tap(find.byKey(const Key('error_retry')));

      verify(() => cubit.load()).called(1);
    });

    testWidgets('selecting the Kitchen chip shows only Kitchen products', (
      tester,
    ) async {
      final repository = MockCatalogRepository();
      when(
        repository.getAll,
      ).thenAnswer((_) async => const Success(products));
      final realCubit = CatalogCubit(repository);
      addTearDown(realCubit.close);
      await realCubit.load();
      await tester.pumpApp(
        BlocProvider<CatalogCubit>.value(
          value: realCubit,
          child: const Scaffold(body: CatalogView()),
        ),
      );
      expect(find.byKey(const Key('product_tile_P002')), findsOneWidget);

      await tester.tap(find.byKey(const Key('category_chip_kitchen')));
      await tester.pump();

      expect(find.byKey(const Key('product_tile_P001')), findsOneWidget);
      expect(find.byKey(const Key('product_tile_P002')), findsNothing);

      await tester.tap(find.byKey(const Key('category_chip_all')));
      await tester.pump();

      expect(find.byKey(const Key('product_tile_P002')), findsOneWidget);
    });
  });
}
