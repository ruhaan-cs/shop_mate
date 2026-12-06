import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/widgets/empty_view.dart';
import 'package:shop_mate/core/widgets/error_view.dart';
import 'package:shop_mate/features/catalog/cubit/catalog_cubit.dart';
import 'package:shop_mate/features/catalog/view/widgets/product_tile.dart';
import 'package:shop_mate/l10n/l10n.dart';

class CatalogView extends StatelessWidget {
  const CatalogView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CatalogCubit, CatalogState>(
      builder: (context, state) => switch (state) {
        CatalogInitial() ||
        CatalogLoading() => const Center(child: CircularProgressIndicator()),
        CatalogSuccess(:final products) when products.isEmpty => EmptyView(
          message: context.l10n.catalogEmpty,
        ),
        CatalogSuccess(:final products) => ListView.builder(
          key: const Key('catalog_list'),
          itemCount: products.length,
          itemBuilder: (context, i) => ProductTile(product: products[i]),
        ),
        CatalogFailure(:final failure) => ErrorView(
          failure: failure,
          onRetry: () => context.read<CatalogCubit>().load(),
        ),
      },
    );
  }
}
