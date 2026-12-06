import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/features/assistant/data/answer_parser.dart';

import '../../../helpers/helpers.dart';

void main() {
  group('AnswerParser.parse', () {
    test('keeps the known product and drops the unknown id', () {
      final parsed = AnswerParser.parse(
        'Try [[P003]] or [[P999]]',
        fixtureProducts,
      );

      expect(parsed.products.map((p) => p.id), ['P003']);
      expect(parsed.unknownIds, ['P999']);
    });
  });
}
