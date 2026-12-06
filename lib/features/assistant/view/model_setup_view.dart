import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_mate/core/llm/model_file.dart';
import 'package:shop_mate/core/llm/model_file_checker.dart';
import 'package:shop_mate/core/widgets/error_view.dart';
import 'package:shop_mate/features/assistant/cubit/model_setup_cubit.dart';
import 'package:shop_mate/l10n/l10n.dart';

/// Shows where the model stands (missing, loading, ready, error), how to copy
/// it to the phone, and the Load action.
class ModelSetupView extends StatefulWidget {
  const ModelSetupView({super.key});

  @override
  State<ModelSetupView> createState() => _ModelSetupViewState();
}

class _ModelSetupViewState extends State<ModelSetupView> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // The user may have copied the file while the app was in the background.
    _lifecycle = AppLifecycleListener(
      onResume: () {
        if (mounted) unawaited(context.read<ModelSetupCubit>().check());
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
    return BlocBuilder<ModelSetupCubit, ModelSetupState>(
      builder: (context, state) => switch (state) {
        ModelFailure(:final failure) => ErrorView(
          failure: failure,
          onRetry: () => context.read<ModelSetupCubit>().check(),
        ),
        _ => ListView(
          key: const Key('model_setup_page'),
          padding: const EdgeInsets.all(16),
          children: [
            _StatusRow(state: state),
            if (state case ModelLoading(:final progress)) ...[
              const SizedBox(height: 12),
              LinearProgressIndicator(value: progress),
            ],
            if (_fileOf(state) case final file?) ...[
              const SizedBox(height: 16),
              Text(
                context.l10n.modelPathLabel,
                style: Theme.of(context).textTheme.labelLarge,
              ),
              SelectableText(file.path),
            ],
            if (state
                case ModelMissing(:final file) ||
                    ModelIncomplete(:final file)) ...[
              const SizedBox(height: 16),
              _CopyInstructions(file: file),
            ],
            const SizedBox(height: 16),
            _Actions(state: state),
          ],
        ),
      },
    );
  }

  ModelFile? _fileOf(ModelSetupState state) => switch (state) {
    ModelMissing(:final file) ||
    ModelIncomplete(:final file) ||
    ModelFound(:final file) ||
    ModelLoading(:final file) ||
    ModelLoadFailed(:final file) => file,
    ModelChecking() || ModelReady() || ModelFailure() => null,
  };
}

class _StatusRow extends StatelessWidget {
  const _StatusRow({required this.state});

  final ModelSetupState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final (icon, text) = switch (state) {
      ModelChecking() => (null, l10n.modelStatusChecking),
      ModelMissing() => (Icons.folder_off_outlined, l10n.modelStatusMissing),
      ModelIncomplete(:final file) => (
        Icons.warning_amber_outlined,
        l10n.modelStatusIncomplete(
          '${file.sizeBytes ?? 0}',
          '$kModelExpectedBytes',
        ),
      ),
      ModelFound() => (Icons.check_circle_outline, l10n.modelStatusFound),
      ModelLoading() => (Icons.downloading_outlined, l10n.modelStatusLoading),
      ModelReady() => (Icons.check_circle, l10n.modelStatusReady),
      ModelLoadFailed() => (
        Icons.error_outline,
        l10n.modelStatusLoadFailed,
      ),
      ModelFailure() => (Icons.error_outline, l10n.errorUnknown),
    };
    return Row(
      children: [
        if (icon == null)
          const SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(strokeWidth: 3),
          )
        else
          Icon(icon, color: theme.colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            key: const Key('model_status'),
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}

class _CopyInstructions extends StatelessWidget {
  const _CopyInstructions({required this.file});

  final ModelFile file;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final command =
        'xcrun devicectl device copy to --device <device-id> '
        '--source ~/models/$kModelFileName '
        '--destination Documents/$kModelFileName '
        '--domain-type appDataContainer '
        '--domain-identifier ${file.bundleId}';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.modelInstructionsTitle,
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Text(l10n.modelInstructionsFinder(kModelFileName)),
            const SizedBox(height: 8),
            Text(l10n.modelInstructionsTerminal),
            const SizedBox(height: 4),
            SelectableText(
              command,
              style: theme.textTheme.bodySmall?.copyWith(
                fontFamily: 'Menlo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Actions extends StatelessWidget {
  const _Actions({required this.state});

  final ModelSetupState state;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ModelSetupCubit>();
    final l10n = context.l10n;
    return switch (state) {
      ModelMissing() || ModelIncomplete() => Align(
        alignment: Alignment.centerLeft,
        child: TextButton(
          key: const Key('model_recheck_button'),
          onPressed: cubit.check,
          child: Text(l10n.modelRecheckButton),
        ),
      ),
      ModelFound() || ModelLoading() || ModelLoadFailed() => Align(
        alignment: Alignment.centerLeft,
        child: FilledButton(
          key: const Key('model_load_button'),
          onPressed: state is ModelLoading ? null : cubit.load,
          child: Text(
            state is ModelLoadFailed ? l10n.retry : l10n.modelLoadButton,
          ),
        ),
      ),
      ModelChecking() ||
      ModelReady() ||
      ModelFailure() => const SizedBox.shrink(),
    };
  }
}
