import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:shop_mate/core/catalog/product.dart';
import 'package:shop_mate/core/result/app_failure.dart';

part 'chat_message.freezed.dart';

/// Where a message is in its life. User messages are always `done`.
enum MessageStatus {
  /// The answer is still arriving.
  streaming,

  /// The answer is complete.
  done,

  /// The user pressed Stop; `text` holds what arrived.
  stopped,

  /// Generating failed; `failure` says how, `text` holds what arrived.
  error,

  /// Nothing in the catalog matched the question, so the engine was not
  /// asked. The view shows a fixed, localized reply.
  noMatch,
}

@freezed
abstract class ChatMessage with _$ChatMessage {
  const factory ChatMessage({
    required String text,
    required bool isUser,
    @Default(MessageStatus.done) MessageStatus status,

    /// Catalog products the answer recommends (known ids only).
    @Default([]) List<Product> products,
    double? tokensPerSecond,
    AppFailure? failure,
  }) = _ChatMessage;

  const ChatMessage._();

  /// No text: messages can end up in logs and crash breadcrumbs.
  @override
  String toString() =>
      'ChatMessage(isUser: $isUser, status: ${status.name}, '
      'chars: ${text.length}, products: ${products.length})';
}
