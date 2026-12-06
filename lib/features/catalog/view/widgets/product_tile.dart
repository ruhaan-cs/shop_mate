import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_mate/core/catalog/price_format.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/features/catalog/view/product_detail_page.dart';
import 'package:shop_mate/features/catalog/view/widgets/category_ui.dart';
import 'package:shop_mate/l10n/l10n.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({required this.product, super.key});

  final Product product;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: Key('product_tile_${product.id}'),
      isThreeLine: true,
      onTap: () => context.push(ProductDetailPage.location(product.id)),
      leading: CircleAvatar(child: Icon(product.category.icon)),
      title: Text(product.name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(formatPrice(product.priceCents)),
          const SizedBox(height: 4),
          Chip(
            label: Text(product.category.label(context.l10n)),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}
