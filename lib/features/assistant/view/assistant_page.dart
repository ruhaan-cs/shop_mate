import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/di/injection.dart';
import 'package:shop_mate/core/llm/llm_engine.dart';
import 'package:shop_mate/features/assistant/cubit/chat_cubit.dart';
import 'package:shop_mate/features/assistant/cubit/model_setup_cubit.dart';
import 'package:shop_mate/features/assistant/view/chat_view.dart';
import 'package:shop_mate/features/assistant/view/model_setup_view.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// Route target for `/assistant`. The gate: model setup until the engine is
/// loaded, then the chat, on the same route.
class AssistantPage extends StatelessWidget {
  const AssistantPage({super.key});

  static const path = '/assistant';

  @override
  Widget build(BuildContext context) {
    final engine = getIt<LlmEngine>();
    return Scaffold(
      key: const Key('assistant_page'),
      appBar: AppBar(title: Text(context.l10n.assistantTitle)),
      body: engine.isLoaded
          ? _Chat(engine: engine)
          : BlocProvider(
              create: (_) {
                final cubit = ModelSetupCubit(engine, getIt());
                unawaited(cubit.check());
                return cubit;
              },
              child: BlocSelector<ModelSetupCubit, ModelSetupState, bool>(
                selector: (state) => state is ModelReady,
                builder: (context, isReady) =>
                    isReady ? _Chat(engine: engine) : const ModelSetupView(),
              ),
            ),
    );
  }
}

class _Chat extends StatelessWidget {
  const _Chat({required this.engine});

  final LlmEngine engine;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatCubit(engine, getIt()),
      child: const ChatView(),
    );
  }
}
