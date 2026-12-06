import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shop_mate/core/catalog/category.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/features/catalog/cubit/product_detail_cubit.dart';
import 'package:shop_mate/features/catalog/view/product_detail_view.dart';

import '../../../helpers/helpers.dart';

class MockProductDetailCubit extends MockCubit<ProductDetailState>
    implements ProductDetailCubit {}

void main() {
  const product = Product(
    id: 'P001',
    name: 'Insulated Lunchbox',
    category: Category.kitchen,
    priceCents: 1200,
    description: 'Keeps lunch cold.',
    tags: ['lunch', 'school'],
  );

  group('ProductDetailView', () {
    testWidgets(r'shows $12.00 for priceCents 1200', (tester) async {
      final cubit = MockProductDetailCubit();
      when(
        () => cubit.state,
      ).thenReturn(const ProductDetailState.success(product));

      await tester.pumpApp(
        BlocProvider<ProductDetailCubit>.value(
          value: cubit,
          child: const ProductDetailView(),
        ),
      );

      expect(find.byKey(const Key('product_detail_page')), findsOneWidget);
      expect(find.text(r'$12.00'), findsOneWidget);
      expect(find.text('Insulated Lunchbox'), findsOneWidget);
      expect(find.text('Kitchen'), findsOneWidget);
      expect(find.text('Keeps lunch cold.'), findsOneWidget);
      expect(find.text('lunch'), findsOneWidget);
      expect(find.text('school'), findsOneWidget);
    });
  });
}
