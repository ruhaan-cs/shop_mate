import 'package:flutter/material.dart';
import 'package:shop_mate/core/catalog/category.dart';
import 'package:shop_mate/features/catalog/view/widgets/category_ui.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// "All" plus one chip per [Category]. Scrolls sideways so large text fits.
class CategoryChips extends StatelessWidget {
  const CategoryChips({
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final Category? selected;
  final ValueChanged<Category?> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        spacing: 8,
        children: [
          ChoiceChip(
            key: const Key('category_chip_all'),
            label: Text(l10n.categoryAll),
            selected: selected == null,
            onSelected: (_) => onSelected(null),
          ),
          for (final category in Category.values)
            ChoiceChip(
              key: Key('category_chip_${category.name}'),
              label: Text(category.label(l10n)),
              selected: selected == category,
              onSelected: (_) => onSelected(category),
            ),
        ],
      ),
    );
  }
}
