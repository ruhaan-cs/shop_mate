import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/features/assistant/cubit/chat_cubit.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// Three example questions shown in an empty chat. Tapping one sends it.
class StarterChips extends StatelessWidget {
  const StarterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final questions = [
      l10n.chatStarter1,
      l10n.chatStarter2,
      l10n.chatStarter3,
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 8,
        children: [
          for (final (i, question) in questions.indexed)
            ActionChip(
              key: Key('starter_chip_$i'),
              label: Text(question),
              onPressed: () =>
                  unawaited(context.read<ChatCubit>().send(question)),
            ),
        ],
      ),
    );
  }
}
