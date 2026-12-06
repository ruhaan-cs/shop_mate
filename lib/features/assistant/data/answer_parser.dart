import 'package:shop_mate/core/catalog/product.dart';

/// The products an answer recommends and the ids it made up.
class ParsedAnswer {
  const ParsedAnswer({required this.products, required this.unknownIds});

  /// Catalog products mentioned, in order, without repeats.
  final List<Product> products;

  /// Ids in the answer that are not in the catalog.
  final List<String> unknownIds;
}

/// Reads the `[[ID]]` tokens of a model answer. Pure Dart.
abstract final class AnswerParser {
  static final _token = RegExp(r'\[\[([A-Za-z0-9_-]+)\]\]');

  // A token that is still being streamed: `[`, `[[`, `[[P00`, `[[P003]`.
  static final _unfinished = RegExp(r'\[(\[[A-Za-z0-9_-]*\]?)?$');

  /// Looks every id of [answer] up in [catalog].
  static ParsedAnswer parse(String answer, List<Product> catalog) {
    final byId = {for (final p in catalog) p.id: p};
    final products = <Product>[];
    final unknown = <String>[];
    for (final match in _token.allMatches(answer)) {
      final id = match.group(1);
      if (id == null) continue;
      final product = byId[id];
      if (product == null) {
        if (!unknown.contains(id)) unknown.add(id);
      } else if (!products.contains(product)) {
        products.add(product);
      }
    }
    return ParsedAnswer(products: products, unknownIds: unknown);
  }

  /// [answer] without complete tokens and without a trailing unfinished one,
  /// so the user never sees ids while the answer streams.
  static String displayText(String answer) => answer
      .replaceAll(_token, '')
      .replaceFirst(_unfinished, '')
      .replaceAll(RegExp(' {2,}'), ' ');
}
