import 'package:shop_mate/core/catalog/product.dart';

/// Finds the catalog products that best match a question by keyword overlap
/// (no vector search). Pure Dart.
class Retriever {
  const Retriever({this.limit = 5});

  /// Most products returned.
  final int limit;

  static const _stopWords = {
    'a', 'an', 'the', 'for', 'to', 'of', 'in', 'on', 'and', 'or', 'with', //
    'my', 'i', 'me', 'is', 'are', 'do', 'you', 'have', 'any', 'what', 'which',
    'can', 'need', 'want', 'some', 'please', 'looking', 'show', 'get', 'it',
  };

  /// Products matching [question], best first, at most [limit]. Products
  /// with no matching word are left out, so an unrelated question gives an
  /// empty list. Ties keep catalog order.
  List<Product> retrieve(String question, List<Product> catalog) {
    final words = _words(question).where((w) => !_stopWords.contains(w));
    final terms = words.toSet();
    if (terms.isEmpty) return const [];
    final scored =
        <(Product, int)>[
            for (final product in catalog) (product, _score(product, terms)),
          ].where((entry) => entry.$2 > 0).toList()
          ..sort((a, b) => b.$2.compareTo(a.$2));
    return [for (final entry in scored.take(limit)) entry.$1];
  }

  // Name and tags count more than the description.
  int _score(Product product, Set<String> terms) {
    final name = _words(product.name).toSet();
    final category = _words(product.category.name).toSet();
    final tags = product.tags.expand(_words).toSet();
    final description = _words(product.description).toSet();
    var score = 0;
    for (final term in terms) {
      if (name.contains(term)) score += 3;
      if (tags.contains(term)) score += 2;
      if (category.contains(term)) score += 2;
      if (description.contains(term)) score += 1;
    }
    return score;
  }

  /// Lowercase words with a trailing plural "s" removed.
  static List<String> _words(String text) => [
    for (final raw in text.toLowerCase().split(RegExp('[^a-z0-9]+')))
      if (raw.isNotEmpty) _singular(raw),
  ];

  static String _singular(String word) =>
      word.length > 3 && word.endsWith('s') && !word.endsWith('ss')
      ? word.substring(0, word.length - 1)
      : word;
}
