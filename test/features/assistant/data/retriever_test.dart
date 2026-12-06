import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/features/assistant/data/retriever.dart';

import '../../../helpers/helpers.dart';

void main() {
  const retriever = Retriever();

  group('Retriever.retrieve', () {
    test('ranks the lunchbox products first for "lunchbox for school"', () {
      final ids = retriever
          .retrieve('lunchbox for school', fixtureProducts)
          .map((p) => p.id)
          .toList();

      expect(ids.take(3), unorderedEquals(['P001', 'P002', 'P003']));
      expect(ids, contains('P006'));
    });

    test('returns an empty list when nothing matches', () {
      expect(retriever.retrieve('asdfgh', fixtureProducts), isEmpty);
    });
  });
}
