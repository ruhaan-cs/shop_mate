import 'package:flutter/material.dart';
import 'package:shop_mate/features/catalog/view/catalog_page.dart';
import 'package:shop_mate/l10n/l10n.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const path = '/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.homeTitle)),
      body: const CatalogPage(),
    );
  }
}
