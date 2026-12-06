import 'package:flutter/material.dart';
import 'package:shop_mate/core/result/app_failure.dart';
import 'package:shop_mate/core/widgets/failure_message.dart';
import 'package:shop_mate/features/assistant/data/answer_parser.dart';
import 'package:shop_mate/features/assistant/data/models/chat_message.dart';
import 'package:shop_mate/features/assistant/view/widgets/product_card.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// One chat message: the user's question, or the assistant's answer in any
/// of its states.
class MessageBubble extends StatelessWidget {
  const MessageBubble({required this.message, super.key});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isUser = message.isUser;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.85,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: isUser
                ? colors.primaryContainer
                : colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _body(context),
                for (final product in message.products)
                  ProductCard(product: product),
                if (message.tokensPerSecond case final tps?)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      context.l10n.chatTokensBadge(tps.toStringAsFixed(1)),
                      key: const Key('tokens_per_sec_badge'),
                      style: theme.textTheme.labelSmall,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _body(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final shown = AnswerParser.displayText(message.text);
    if (message.isUser) return Text(message.text);
    switch (message.status) {
      case MessageStatus.noMatch:
        return Text(l10n.chatNoMatch);
      case MessageStatus.error:
        return Text(
          (message.failure ?? const UnknownFailure()).localized(l10n),
          style: TextStyle(color: theme.colorScheme.error),
        );
      case MessageStatus.streaming when shown.isEmpty:
        return Text(
          l10n.chatThinking,
          style: const TextStyle(fontStyle: FontStyle.italic),
        );
      case MessageStatus.stopped:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (shown.isNotEmpty) Text(shown),
            Text(l10n.chatStopped, style: theme.textTheme.labelSmall),
          ],
        );
      case MessageStatus.streaming:
      case MessageStatus.done:
        return Text(shown);
    }
  }
}
