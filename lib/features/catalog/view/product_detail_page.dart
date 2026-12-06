import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/di/injection.dart';
import 'package:shop_mate/features/catalog/cubit/product_detail_cubit.dart';
import 'package:shop_mate/features/catalog/view/product_detail_view.dart';

/// Route target for `/products/:id`. Loads the product itself, so deep links
/// and cold starts work and an unknown id shows the error state.
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({required this.id, super.key});

  static const path = '/products/:id';

  /// The concrete location for [id].
  static String location(String id) => '/products/$id';

  final String id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = ProductDetailCubit(getIt(), id);
        unawaited(cubit.load());
        return cubit;
      },
      child: const ProductDetailView(),
    );
  }
}
