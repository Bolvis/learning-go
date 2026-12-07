import 'package:material_ui/material_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_dimens.dart';

/// "Previous lesson" / "Next lesson" buttons.
class LessonNavigation extends StatelessWidget {
  /// Creates the navigation; a `null` callback hides that button.
  const LessonNavigation({
    required this.onPrevious,
    required this.onNext,
    super.key,
  });

  /// Goes to the previous lesson.
  final VoidCallback? onPrevious;

  /// Goes to the next lesson.
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final previous = onPrevious;
    final next = onNext;

    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: AppSpacing.medium,
      runSpacing: AppSpacing.medium,
      children: [
        if (previous != null)
          OutlinedButton.icon(
            onPressed: previous,
            icon: const Icon(Icons.arrow_back_rounded),
            label: Text(strings.previousLesson),
          ),
        if (next != null)
          FilledButton.icon(
            onPressed: next,
            icon: const Icon(Icons.arrow_forward_rounded),
            iconAlignment: IconAlignment.end,
            label: Text(strings.nextLesson),
          ),
      ],
    );
  }
}
