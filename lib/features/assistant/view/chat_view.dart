import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/widgets/empty_view.dart';
import 'package:shop_mate/features/assistant/cubit/chat_cubit.dart';
import 'package:shop_mate/features/assistant/data/models/chat_message.dart';
import 'package:shop_mate/features/assistant/view/widgets/chat_input_bar.dart';
import 'package:shop_mate/features/assistant/view/widgets/message_bubble.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// The conversation: messages, and the input bar below.
class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Going to the background stops the answer; the partial text stays.
    _lifecycle = AppLifecycleListener(
      onPause: () {
        if (mounted) unawaited(context.read<ChatCubit>().stop());
      },
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: BlocSelector<ChatCubit, ChatState, List<ChatMessage>>(
            selector: (state) => state.messages,
            builder: (context, messages) => messages.isEmpty
                ? EmptyView(
                    message: context.l10n.chatEmpty,
                    icon: Icons.auto_awesome,
                  )
                : ListView.separated(
                    key: const Key('chat_list'),
                    padding: const EdgeInsets.all(12),
                    itemCount: messages.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (context, i) => MessageBubble(
                      key: Key('chat_message_$i'),
                      message: messages[i],
                    ),
                  ),
          ),
        ),
        const ChatInputBar(),
      ],
    );
  }
}
