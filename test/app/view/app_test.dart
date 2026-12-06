import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/app/app.dart';
import 'package:shop_mate/features/home/view/home_page.dart';

import '../../helpers/helpers.dart';

void main() {
  group('App', () {
    testWidgets('starts on HomePage', (tester) async {
      stubCatalogRepository();
      await tester.pumpWidget(const App());
      await tester.pumpAndSettle();

      expect(find.byType(HomePage), findsOneWidget);
    });
  });
}
