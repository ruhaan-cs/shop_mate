import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/features/assistant/data/prompt_builder.dart';

import '../../../helpers/helpers.dart';

void main() {
  const builder = PromptBuilder();
  final productLine = RegExp(r'^\[\[(\w+)\]\] ', multiLine: true);
  final retrieved = fixtureProducts.take(2).toList();

  group('PromptBuilder.build', () {
    test('contains exactly the retrieved products, without prices', () {
      final prompt = builder.build(
        question: 'lunchbox?',
        products: retrieved,
        history: const [],
      );

      final ids = productLine.allMatches(prompt).map((m) => m.group(1));
      expect(ids, ['P001', 'P002']);
      expect(prompt, contains('[[P001]] Insulated Lunchbox | kitchen'));
      expect(prompt, isNot(contains(r'$')));
      expect(prompt, contains('lunchbox?'));
    });

    test('keeps at most the last 4 turns of history', () {
      final history = [
        for (var i = 1; i <= 6; i++)
          ChatTurn(
            isUser: i.isOdd,
            text: 'turn number $i',
          ),
      ];

      final prompt = builder.build(
        question: 'now',
        products: retrieved,
        history: history,
      );

      expect(prompt, isNot(contains('turn number 1')));
      expect(prompt, isNot(contains('turn number 2')));
      for (final i in [3, 4, 5, 6]) {
        expect(prompt, contains('turn number $i'));
      }
    });
  });
}
