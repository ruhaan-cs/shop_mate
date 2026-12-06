import 'dart:async';

import 'package:shop_mate/core/llm/llm_engine.dart';

/// Deterministic [LlmEngine] for development, demos and tests.
///
/// Answers with the first two product ids it finds in the prompt (lines that
/// start with a double-bracket id), streamed one word at a time. Starts
/// loaded unless `startLoaded` is false.
class FakeLlmEngine implements LlmEngine {
  FakeLlmEngine({
    this.wordDelay = const Duration(milliseconds: 30),
    this.answer,
    this.generateError,
    bool startLoaded = true,
  }) : _loaded = startLoaded;

  /// Pause before each word.
  final Duration wordDelay;

  /// Fixed answer. When null, one is built from the prompt.
  final String? answer;

  /// When set, [generate] throws it instead of streaming.
  Exception? generateError;

  bool _loaded;
  bool _cancelled = false;

  static final _idLine = RegExp(r'^\[\[([^\]]+)\]\]', multiLine: true);

  @override
  bool get isLoaded => _loaded;

  @override
  Future<void> load({void Function(double progress)? onProgress}) async {
    onProgress?.call(1);
    _loaded = true;
  }

  @override
  Stream<String> generate(String prompt) async* {
    _cancelled = false;
    final error = generateError;
    if (error != null) throw error;
    final words = (answer ?? _answerFor(prompt)).split(' ');
    for (var i = 0; i < words.length; i++) {
      await Future<void>.delayed(wordDelay);
      if (_cancelled) return;
      yield i == words.length - 1 ? words[i] : '${words[i]} ';
    }
  }

  @override
  Future<void> cancel() async => _cancelled = true;

  @override
  Future<void> dispose() async => _loaded = false;

  String _answerFor(String prompt) {
    final ids = [
      for (final match in _idLine.allMatches(prompt)) match.group(1),
    ].take(2).toList();
    if (ids.isEmpty) return 'I could not find a matching product.';
    return 'Here are some options: ${ids.map((id) => '[[$id]]').join(' and ')}.'
        ' Tap a card for details.';
  }
}
