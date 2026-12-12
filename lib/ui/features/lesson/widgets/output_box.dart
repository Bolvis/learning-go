import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';

/// A heading and a terminal-like box with program text: what it printed,
/// what was typed or what it should print.
class OutputBox extends StatelessWidget {
  /// Creates a box showing [text].
  OutputBox({required this.label, required String text, super.key})
    : spans = [
        TextSpan(
          text: text,
          style: AppTypography.code(AppColors.code.foreground),
        ),
      ];

  /// Creates a box showing [spans], styled by the caller.
  const OutputBox.rich({required this.label, required this.spans, super.key});

  /// The heading above the box.
  final String label;

  /// The text in the box.
  final List<InlineSpan> spans;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelLarge
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: AppSpacing.xSmall),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.code.background,
            borderRadius: BorderRadius.circular(AppRadii.small),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.medium),
            child: SelectableText.rich(TextSpan(children: spans)),
          ),
        ),
      ],
    );
  }
}
