import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/core/catalog/price_format.dart';

void main() {
  test(r'formats 1200 cents as $12.00', () {
    expect(formatPrice(1200), r'$12.00');
  });
}
