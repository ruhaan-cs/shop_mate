import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/features/assistant/cubit/chat_cubit.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// Text field plus Send, which becomes Stop while an answer is streaming.
class ChatInputBar extends StatefulWidget {
  const ChatInputBar({super.key});

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text;
    if (text.trim().isEmpty) return;
    _controller.clear();
    unawaited(context.read<ChatCubit>().send(text));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                key: const Key('chat_input'),
                controller: _controller,
                inputFormatters: [
                  LengthLimitingTextInputFormatter(kMaxQuestionLength),
                ],
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => _send(),
                minLines: 1,
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: l10n.chatInputHint,
                  border: const OutlineInputBorder(),
                  isDense: true,
                ),
              ),
            ),
            BlocSelector<ChatCubit, ChatState, bool>(
              selector: (state) => state.isGenerating,
              builder: (context, isGenerating) => isGenerating
                  ? IconButton(
                      key: const Key('chat_stop'),
                      tooltip: l10n.chatStop,
                      icon: const Icon(Icons.stop_circle_outlined),
                      onPressed: () => context.read<ChatCubit>().stop(),
                    )
                  : IconButton(
                      key: const Key('chat_send'),
                      tooltip: l10n.chatSend,
                      icon: const Icon(Icons.send),
                      onPressed: _send,
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
