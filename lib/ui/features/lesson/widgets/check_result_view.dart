import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/check_result.dart';
import '../../../../domain/models/program_run.dart';
import '../../../../domain/models/run_status.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/widgets/confetti_burst.dart';
import 'output_box.dart';
import 'run_output_view.dart';
import 'status_banner.dart';

/// Whether the learner's program passed the lesson's checks; if not, what
/// it was given, what it should have printed and what it did (ADR-0021).
class CheckResultView extends StatelessWidget {
  /// Creates the view.
  const CheckResultView({required this.result, super.key});

  /// The result of the latest check.
  final CheckResult result;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);

    return switch (result) {
      // A new check builds a new view, so every pass throws confetti.
      CheckPassed(:final checkCount) => ConfettiBurst(
        child: StatusBanner(
          message: strings.checkPassed(checkCount),
          colors: AppColors.mintPair,
        ),
      ),
      // Which check doesn't matter when the code doesn't compile or the
      // learner stopped it: the run explains what happened.
      CheckFailed(
        run: final run &&
            ProgramRun(status: RunStatus.compileError || RunStatus.stopped),
      ) =>
        RunOutputView(isRunning: false, run: run, error: null),
      CheckFailed(
        :final checkNumber,
        :final checkCount,
        :final input,
        :final expectedOutput,
        :final run,
      ) =>
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            StatusBanner(
              message: strings.checkFailed(checkNumber, checkCount),
              colors: AppColors.tangerinePair,
            ),
            if (input.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.small),
              OutputBox(label: strings.checkInput, text: input),
            ],
            const SizedBox(height: AppSpacing.small),
            OutputBox(label: strings.checkExpectedOutput, text: expectedOutput),
            const SizedBox(height: AppSpacing.small),
            if (run.status == RunStatus.finished &&
                run.exitCode == 0 &&
                !run.isTruncated)
              OutputBox(
                label: strings.checkActualOutput,
                text: run.output.isEmpty
                    ? strings.runNoOutput
                    : run.output.trimRight(),
              )
            else
              // It crashed or ran too long: say so, with what it printed.
              RunOutputView(isRunning: false, run: run, error: null),
          ],
        ),
    };
  }
}
