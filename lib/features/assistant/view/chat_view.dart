import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/widgets/empty_view.dart';
import 'package:shop_mate/features/assistant/cubit/chat_cubit.dart';
import 'package:shop_mate/features/assistant/data/models/chat_message.dart';
import 'package:shop_mate/features/assistant/view/widgets/chat_input_bar.dart';
import 'package:shop_mate/features/assistant/view/widgets/message_bubble.dart';
import 'package:shop_mate/features/assistant/view/widgets/starter_chips.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// The conversation: messages, and the input bar below.
class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> {
  late final AppLifecycleListener _lifecycle;
  final _scroll = ScrollController();

  // Follow the latest token until the user scrolls up; sending a question
  // (an answer starting) turns it back on.
  bool _follow = true;
  bool _wasGenerating = false;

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
    _scroll.dispose();
    super.dispose();
  }

  void _onChat(ChatState state) {
    if (state.isGenerating && !_wasGenerating) _follow = true;
    _wasGenerating = state.isGenerating;
    if (!_follow) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_follow && _scroll.hasClients) {
        _scroll.jumpTo(_scroll.position.maxScrollExtent);
      }
    });
  }

  bool _onUserScroll(UserScrollNotification notification) {
    // `forward` means the content moves down: the user scrolls up.
    if (notification.direction == ScrollDirection.forward) _follow = false;
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatCubit, ChatState>(
      listener: (context, state) => _onChat(state),
      child: Column(
        children: [
          Expanded(
            child: BlocSelector<ChatCubit, ChatState, int>(
              selector: (state) => state.messages.length,
              builder: (context, count) => count == 0
                  ? Column(
                      children: [
                        Expanded(
                          child: EmptyView(
                            message: context.l10n.chatEmpty,
                            icon: Icons.auto_awesome,
                          ),
                        ),
                        const Flexible(
                          child: SingleChildScrollView(child: StarterChips()),
                        ),
                        const SizedBox(height: 8),
                      ],
                    )
                  : NotificationListener<UserScrollNotification>(
                      onNotification: _onUserScroll,
                      child: ListView.separated(
                        key: const Key('chat_list'),
                        controller: _scroll,
                        padding: const EdgeInsets.all(12),
                        itemCount: count,
                        separatorBuilder: (_, _) => const SizedBox(height: 8),
                        // One selector per bubble: while streaming only the
                        // last one rebuilds.
                        itemBuilder: (context, i) =>
                            BlocSelector<ChatCubit, ChatState, ChatMessage?>(
                              selector: (state) =>
                                  state.messages.elementAtOrNull(i),
                              builder: (context, message) => message == null
                                  ? const SizedBox.shrink()
                                  : MessageBubble(
                                      key: Key('chat_message_$i'),
                                      message: message,
                                    ),
                            ),
                      ),
                    ),
            ),
          ),
          const ChatInputBar(),
        ],
      ),
    );
  }
}
