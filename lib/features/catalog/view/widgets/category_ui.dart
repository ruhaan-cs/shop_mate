import 'package:flutter/material.dart';
import 'package:shop_mate/core/catalog/category.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// How a [Category] looks: its icon (the catalog has no network images) and
/// its localized name.
extension CategoryUi on Category {
  IconData get icon => switch (this) {
    Category.kitchen => Icons.kitchen_outlined,
    Category.kids => Icons.child_care_outlined,
    Category.home => Icons.chair_outlined,
    Category.outdoor => Icons.park_outlined,
    Category.tech => Icons.devices_outlined,
  };

  String label(AppLocalizations l10n) => switch (this) {
    Category.kitchen => l10n.categoryKitchen,
    Category.kids => l10n.categoryKids,
    Category.home => l10n.categoryHome,
    Category.outdoor => l10n.categoryOutdoor,
    Category.tech => l10n.categoryTech,
  };
}
