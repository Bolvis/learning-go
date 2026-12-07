import 'package:material_ui/material_ui.dart';

import '../theme/app_dimens.dart';
import '../theme/color_pair.dart';

/// A rounded card with a colored icon badge and a heading.
class SectionCard extends StatelessWidget {
  /// Creates the card.
  const SectionCard({
    required this.title,
    required this.icon,
    required this.accent,
    required this.child,
    super.key,
  });

  /// Heading of the section.
  final String title;

  /// Icon shown in the badge.
  final IconData icon;

  /// Colors of the badge.
  final ColorPair accent;

  /// The section's content.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: accent.background,
                    borderRadius: BorderRadius.circular(AppRadii.small),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.small),
                    child: Icon(icon, color: accent.foreground),
                  ),
                ),
                const SizedBox(width: AppSpacing.medium),
                Expanded(
                  child: Semantics(
                    header: true,
                    child: Text(
                      title,
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.medium),
            child,
          ],
        ),
      ),
    );
  }
}
