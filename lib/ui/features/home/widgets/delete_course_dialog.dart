import 'package:material_ui/material_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';

/// Asks before deleting a course. Pops `true` when confirmed.
class DeleteCourseDialog extends StatelessWidget {
  /// Creates the dialog for the course titled [courseTitle].
  const DeleteCourseDialog({required this.courseTitle, super.key});

  /// Title of the course to delete.
  final String courseTitle;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);

    return AlertDialog(
      title: Text(strings.deleteCourseTitle(courseTitle)),
      content: Text(strings.deleteCourseBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(strings.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(strings.delete),
        ),
      ],
    );
  }
}
