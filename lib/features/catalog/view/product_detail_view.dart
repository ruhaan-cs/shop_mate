import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/catalog/price_format.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/widgets/error_view.dart';
import 'package:shop_mate/features/catalog/cubit/product_detail_cubit.dart';
import 'package:shop_mate/features/catalog/view/widgets/category_ui.dart';
import 'package:shop_mate/l10n/l10n.dart';

class ProductDetailView extends StatelessWidget {
  const ProductDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('product_detail_page'),
      appBar: AppBar(),
      body: BlocBuilder<ProductDetailCubit, ProductDetailState>(
        builder: (context, state) => switch (state) {
          ProductDetailInitial() || ProductDetailLoading() => const Center(
            child: CircularProgressIndicator(),
          ),
          ProductDetailSuccess(:final product) => _ProductDetails(
            product: product,
          ),
          ProductDetailFailure(:final failure) => ErrorView(
            failure: failure,
            onRetry: () => context.read<ProductDetailCubit>().load(),
          ),
        },
      ),
    );
  }
}

class _ProductDetails extends StatelessWidget {
  const _ProductDetails({required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(child: Icon(product.category.icon)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(product.name, style: theme.textTheme.headlineSmall),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            formatPrice(product.priceCents),
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Chip(
            label: Text(product.category.label(context.l10n)),
            visualDensity: VisualDensity.compact,
          ),
          const SizedBox(height: 16),
          Text(product.description, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final tag in product.tags)
                Chip(
                  label: Text(tag),
                  visualDensity: VisualDensity.compact,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
