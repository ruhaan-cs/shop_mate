import 'package:flutter/material.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// Placeholder for the assistant (SHOP-2 replaces it).
class AssistantPage extends StatelessWidget {
  const AssistantPage({super.key});

  static const path = '/assistant';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      key: const Key('assistant_page'),
      appBar: AppBar(title: Text(l10n.assistantTitle)),
      body: Center(
        child: Text(
          l10n.assistantComingSoon,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
