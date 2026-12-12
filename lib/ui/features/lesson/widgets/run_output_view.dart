import 'package:material_ui/material_ui.dart';

import '../../../../data/models/code_run_unsupported_exception.dart';
import '../../../../data/models/go_not_installed_exception.dart';
import '../../../../domain/models/program_run.dart';
import '../../../../domain/models/run_status.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';
import 'output_box.dart';
import 'status_banner.dart';

/// What happened when the learner ran their code: a friendly status and
/// what the program printed.
class RunOutputView extends StatelessWidget {
  /// Creates the view. Shows nothing until the first run.
  const RunOutputView({
    required this.isRunning,
    required this.run,
    required this.error,
    super.key,
  });

  /// Whether the program is running right now.
  final bool isRunning;

  /// The latest run.
  final ProgramRun? run;

  /// Why the latest run could not start.
  final Exception? error;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final run = this.run;
    final error = this.error;

    if (isRunning) {
      return StatusBanner(
        message: strings.runInProgress,
        colors: AppColors.cloudPair,
        showsProgress: true,
      );
    }
    if (error != null) {
      return StatusBanner(
        message: switch (error) {
          GoNotInstalledException() => strings.goNotInstalled,
          CodeRunUnsupportedException() => strings.runInEditorNote,
          _ => strings.runNotPossible,
        },
        colors: AppColors.berryDeepPair,
      );
    }
    if (run == null) {
      return const SizedBox.shrink();
    }

    final (message, colors) = switch (run) {
      ProgramRun(isTruncated: true) => (
        strings.runOutputTruncated,
        AppColors.tangerinePair,
      ),
      ProgramRun(status: RunStatus.compileError) => (
        strings.runCompileError,
        AppColors.berryDeepPair,
      ),
      ProgramRun(status: RunStatus.timedOut) => (
        strings.runTimedOut,
        AppColors.tangerinePair,
      ),
      ProgramRun(status: RunStatus.stopped) => (
        strings.runStopped,
        AppColors.cloudPair,
      ),
      ProgramRun(exitCode: 0) => (strings.runSucceeded, AppColors.mintPair),
      ProgramRun(:final exitCode) => (
        strings.runFailedWithExitCode(exitCode ?? -1),
        AppColors.berryDeepPair,
      ),
    };
    final isEmpty = run.output.isEmpty && run.errors.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        StatusBanner(message: message, colors: colors),
        const SizedBox(height: AppSpacing.small),
        OutputBox.rich(
          label: strings.sectionOutput,
          spans: [
            if (isEmpty)
              TextSpan(
                text: strings.runNoOutput,
                style: AppTypography.code(AppColors.code.foreground),
              ),
            if (run.output.isNotEmpty)
              TextSpan(
                text: run.output,
                style: AppTypography.code(AppColors.code.foreground),
              ),
            if (run.errors.isNotEmpty)
              TextSpan(
                text: run.output.isEmpty || run.output.endsWith('\n')
                    ? run.errors
                    : '\n${run.errors}',
                style: AppTypography.code(AppColors.codeError.foreground),
              ),
          ],
        ),
      ],
    );
  }
}
