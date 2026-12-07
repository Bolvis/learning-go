import 'package:material_ui/material_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_dimens.dart';

/// Shown instead of the course list when there are no courses yet.
class EmptyCourses extends StatelessWidget {
  /// Creates the view.
  const EmptyCourses({
    required this.isBusy,
    required this.onImport,
    required this.onAddExample,
    super.key,
  });

  /// Disables the buttons while an import is running.
  final bool isBusy;

  /// Called by the "Import course" button.
  final VoidCallback onImport;

  /// Called by the "Add example course" button.
  final VoidCallback onAddExample;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.large),
      child: Column(
        children: [
          Icon(
            Icons.school_rounded,
            size: 64,
            color: theme.colorScheme.primary,
          ),
          const SizedBox(height: AppSpacing.medium),
          Text(
            strings.emptyCoursesTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            strings.emptyCoursesBody,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge,
          ),
          const SizedBox(height: AppSpacing.large),
          Wrap(
            spacing: AppSpacing.medium,
            runSpacing: AppSpacing.medium,
            alignment: WrapAlignment.center,
            children: [
              FilledButton.icon(
                onPressed: isBusy ? null : onImport,
                icon: const Icon(Icons.file_open_rounded),
                label: Text(strings.importCourse),
              ),
              OutlinedButton.icon(
                onPressed: isBusy ? null : onAddExample,
                icon: const Icon(Icons.auto_awesome_rounded),
                label: Text(strings.addExampleCourse),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
