import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shop_mate/core/di/injection.dart';
import 'package:shop_mate/core/llm/fake_llm_engine.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/features/assistant/view/assistant_page.dart';
import 'package:shop_mate/features/home/view/home_page.dart';
import 'package:shop_mate/l10n/l10n.dart';

import '../../../helpers/helpers.dart';

void main() {
  group('HomePage', () {
    testWidgets('shows the title and the catalog', (tester) async {
      stubCatalogRepository();

      await tester.pumpApp(const HomePage());
      await tester.pump();

      expect(
        find.descendant(of: find.byType(AppBar), matching: find.text('Home')),
        findsOneWidget,
      );
      expect(find.text('No products yet'), findsOneWidget);
    });

    testWidgets('Ask ShopMate FAB opens the assistant chat and back '
        'returns', (tester) async {
      stubCatalogRepository();
      getIt.registerSingleton<LlmEngine>(FakeLlmEngine());
      final router = GoRouter(
        routes: [
          GoRoute(
            path: HomePage.path,
            builder: (context, state) => const HomePage(),
          ),
          GoRoute(
            path: AssistantPage.path,
            builder: (context, state) => const AssistantPage(),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      );
      await tester.pump();

      expect(find.byKey(const Key('open_assistant_fab')), findsOneWidget);
      expect(find.text('Ask ShopMate'), findsOneWidget);

      await tester.tap(find.byKey(const Key('open_assistant_fab')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('assistant_page')), findsOneWidget);
      expect(find.byKey(const Key('chat_input')), findsOneWidget);

      router.pop();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('assistant_page')), findsNothing);
      expect(find.byKey(const Key('open_assistant_fab')), findsOneWidget);
    });
  });
}
