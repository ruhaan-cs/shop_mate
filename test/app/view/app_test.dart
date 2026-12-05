import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/app/app.dart';
import 'package:shop_mate/features/home/view/home_page.dart';

void main() {
  group('App', () {
    testWidgets('starts on HomePage', (tester) async {
      await tester.pumpWidget(const App());
      await tester.pumpAndSettle();

      expect(find.byType(HomePage), findsOneWidget);
    });
  });
}
