import 'package:material_ui/material_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/widgets/course_text.dart';

/// Hints revealed one at a time, so the learner tries first.
class HintsSection extends StatelessWidget {
  /// Creates the section.
  const HintsSection({
    required this.hints,
    required this.revealedCount,
    required this.onReveal,
    super.key,
  });

  /// All hints of the lesson.
  final List<String> hints;

  /// How many hints are visible.
  final int revealedCount;

  /// Reveals the next hint.
  final VoidCallback onReveal;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    const colors = AppColors.tangerinePair;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (index, hint) in hints.take(revealedCount).indexed) ...[
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.background,
              borderRadius: BorderRadius.circular(AppRadii.small),
            ),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.medium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    strings.hintNumber(index + 1),
                    style: textTheme.labelLarge?.copyWith(
                      color: colors.foreground,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xSmall),
                  CourseText(
                    hint,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colors.foreground,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.small),
        ],
        if (revealedCount < hints.length)
          Align(
            alignment: Alignment.centerLeft,
            child: OutlinedButton.icon(
              onPressed: onReveal,
              icon: const Icon(Icons.lightbulb_outline_rounded),
              label: Text(strings.showHint),
            ),
          ),
      ],
    );
  }
}
