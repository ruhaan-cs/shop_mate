import 'package:flutter_test/flutter_test.dart';
import 'package:shop_mate/core/llm/fake_llm_engine.dart';

void main() {
  const prompt =
      'Products:\n'
      '[[P001]] Insulated Lunchbox | Kitchen | lunch, insulated\n'
      '[[P002]] Bento Lunchbox | Kitchen | lunch, bento\n'
      'Question: lunchbox for school';

  group('FakeLlmEngine.generate', () {
    test('streams the answer word by word, in order', () async {
      final engine = FakeLlmEngine(wordDelay: Duration.zero);

      final chunks = await engine.generate(prompt).toList();

      expect(chunks.length, greaterThan(3));
      expect(
        chunks.join(),
        'Here are some options: [[P001]] and [[P002]]. '
        'Tap a card for details.',
      );
      expect(chunks.first, 'Here ');
    });

    test('cancel stops the stream before the answer is complete', () async {
      final engine = FakeLlmEngine(wordDelay: Duration.zero);
      final chunks = <String>[];

      await for (final chunk in engine.generate(prompt)) {
        chunks.add(chunk);
        if (chunks.length == 2) await engine.cancel();
      }

      expect(chunks, hasLength(2));
    });
  });
}
