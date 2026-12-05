import 'package:flutter/material.dart';
import 'package:shop_mate/core/router/app_router.dart';
import 'package:shop_mate/core/theme/app_theme.dart';
import 'package:shop_mate/l10n/l10n.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: appRouter,
    );
  }
}
