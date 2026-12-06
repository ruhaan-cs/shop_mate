import 'package:shop_mate/core/catalog/product.dart';

/// One message of the conversation, as the prompt needs it.
class ChatTurn {
  const ChatTurn({required this.isUser, required this.text});

  final bool isUser;
  final String text;
}

/// Builds the text sent to the model: rules, the retrieved products (no
/// prices, so the model can't invent them), recent turns and the question.
/// Pure Dart.
class PromptBuilder {
  const PromptBuilder({this.maxTurns = 4});

  /// Most history messages included.
  final int maxTurns;

  String build({
    required String question,
    required List<Product> products,
    required List<ChatTurn> history,
  }) {
    final recent = history.length > maxTurns
        ? history.sublist(history.length - maxTurns)
        : history;
    final buffer = StringBuffer()
      ..writeln('You are ShopMate, a shopping assistant. Rules:')
      ..writeln('- Recommend only products from the list below.')
      ..writeln('- Refer to a product only by its id in double square')
      ..writeln('  brackets, like [[ID]]. Never write prices.')
      ..writeln('- Answer in at most three short sentences.')
      ..writeln()
      ..writeln('Products:');
    for (final p in products) {
      buffer.writeln(
        '[[${p.id}]] ${p.name} | ${p.category.name} | ${p.tags.join(', ')}',
      );
    }
    buffer.writeln();
    for (final turn in recent) {
      buffer.writeln('${turn.isUser ? 'User' : 'Assistant'}: ${turn.text}');
    }
    buffer
      ..writeln('User: $question')
      ..write('Assistant:');
    return buffer.toString();
  }
}
