import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/color_pair.dart';

/// A colored message about running or checking the learner's program,
/// announced by screen readers when it changes.
class StatusBanner extends StatelessWidget {
  /// Creates the banner.
  const StatusBanner({
    required this.message,
    required this.colors,
    this.showsProgress = false,
    super.key,
  });

  /// What to tell the learner.
  final String message;

  /// Background and text colors.
  final ColorPair colors;

  /// Whether to show a spinner, while something is in progress.
  final bool showsProgress;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.background,
          borderRadius: BorderRadius.circular(AppRadii.small),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.medium),
          child: Row(
            children: [
              if (showsProgress) ...[
                SizedBox.square(
                  dimension: AppSpacing.medium,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: colors.foreground,
                  ),
                ),
                const SizedBox(width: AppSpacing.small),
              ],
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: colors.foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
