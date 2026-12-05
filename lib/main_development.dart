import 'package:shop_mate/app/app.dart';
import 'package:shop_mate/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
