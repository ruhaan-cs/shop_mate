import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_mate/core/catalog/price_format.dart';
import 'package:shop_mate/core/catalog/product.dart';

/// A recommended product. Name and price come from the catalog, never from
/// the model. Tapping opens the product detail page.
class ProductCard extends StatelessWidget {
  const ProductCard({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      key: Key('product_card_${product.id}'),
      margin: const EdgeInsets.only(top: 8),
      child: InkWell(
        // The assistant can't import the catalog feature: push by path.
        onTap: () => context.push('/products/${product.id}'),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 56),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(product.name, style: theme.textTheme.titleSmall),
                      Text(
                        formatPrice(product.priceCents),
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
