import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_mate/features/catalog/view/catalog_page.dart';
import 'package:shop_mate/l10n/l10n.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const path = '/';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.homeTitle)),
      body: const CatalogPage(),
      // Home navigates by path: the assistant feature can't be imported here.
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('open_assistant_fab'),
        onPressed: () => context.push('/assistant'),
        icon: const Icon(Icons.auto_awesome),
        label: Text(l10n.assistantTitle),
      ),
    );
  }
}
