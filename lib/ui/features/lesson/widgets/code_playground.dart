import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/check_result.dart';
import '../../../../domain/models/program_run.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/syntax_highlighter.dart';
import 'check_result_view.dart';
import 'code_editing_controller.dart';
import 'code_editor.dart';
import 'run_output_view.dart';
import 'status_banner.dart';

/// Edit the code, type the program's input, run it and see the output,
/// or check it against the lesson's expected output.
///
/// Keeps the edited code itself; give it a key per lesson and language so
/// it starts again from [starterCode] on another lesson.
class CodePlayground extends StatefulWidget {
  /// Creates the playground.
  const CodePlayground({
    required this.programmingLanguage,
    required this.starterCode,
    required this.exampleInputs,
    required this.isRunning,
    required this.lastRun,
    required this.runError,
    required this.onRun,
    required this.onStop,
    this.isChecking = false,
    this.lastCheck,
    this.onCheck,
    super.key,
  });

  /// Language of the code, for syntax highlighting.
  final String programmingLanguage;

  /// The code the editor starts with.
  final String starterCode;

  /// What the learner types in the lesson's example run. The input field
  /// is shown only when there is some.
  final List<String> exampleInputs;

  /// Whether the program is running.
  final bool isRunning;

  /// The latest run.
  final ProgramRun? lastRun;

  /// Why the latest run could not start.
  final Exception? runError;

  /// Runs the code with the typed input.
  final void Function(String code, String input) onRun;

  /// Stops the running program.
  final VoidCallback onStop;

  /// Whether the program is being checked; then [isRunning] is too.
  final bool isChecking;

  /// The latest check, shown instead of [lastRun].
  final CheckResult? lastCheck;

  /// Checks the code against the lesson's checks. The Check button is
  /// shown only when this is set.
  final void Function(String code)? onCheck;

  @override
  State<CodePlayground> createState() => _CodePlaygroundState();
}

class _CodePlaygroundState extends State<CodePlayground> {
  late final CodeEditingController _code = CodeEditingController(
    highlighter: SyntaxHighlighter.forLanguage(widget.programmingLanguage),
    text: _starterText,
  );
  final TextEditingController _input = TextEditingController();

  String get _starterText =>
      widget.starterCode.replaceAll('\t', CodeEditor.indent);

  @override
  void dispose() {
    _code.dispose();
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final isRunning = widget.isRunning;
    final onCheck = widget.onCheck;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CodeEditor(controller: _code, isEnabled: !isRunning),
        if (widget.exampleInputs.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.medium),
          TextField(
            controller: _input,
            enabled: !isRunning,
            minLines: 2,
            maxLines: null,
            keyboardType: TextInputType.multiline,
            autocorrect: false,
            decoration: InputDecoration(
              labelText: strings.programInputLabel,
              hintText: widget.exampleInputs.join('\n'),
              border: const OutlineInputBorder(),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.medium),
        Wrap(
          spacing: AppSpacing.medium,
          runSpacing: AppSpacing.small,
          children: [
            if (isRunning)
              FilledButton.tonalIcon(
                onPressed: widget.onStop,
                icon: const Icon(Icons.stop_rounded),
                label: Text(strings.stopRun),
              )
            else
              FilledButton.icon(
                onPressed: () => widget.onRun(_code.text, _input.text),
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(strings.runCode),
              ),
            if (onCheck != null)
              FilledButton.tonalIcon(
                onPressed: isRunning ? null : () => onCheck(_code.text),
                icon: const Icon(Icons.fact_check_rounded),
                label: Text(strings.checkCode),
              ),
            OutlinedButton.icon(
              onPressed: isRunning ? null : () => _code.text = _starterText,
              icon: const Icon(Icons.restart_alt_rounded),
              label: Text(strings.resetCode),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.medium),
        switch ((widget.isChecking, widget.lastCheck)) {
          (true, _) => StatusBanner(
            message: strings.checkInProgress,
            colors: AppColors.cloudPair,
            showsProgress: true,
          ),
          (false, final lastCheck?) => CheckResultView(result: lastCheck),
          (false, null) => RunOutputView(
            isRunning: isRunning,
            run: widget.lastRun,
            error: widget.runError,
          ),
        },
      ],
    );
  }
}
