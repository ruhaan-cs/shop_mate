import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/features/home/view/home_page.dart';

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
  });
}
