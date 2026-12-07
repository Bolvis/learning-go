import 'package:material_ui/material_ui.dart';

import '../../../../data/models/course_format_exception.dart';
import '../../../../data/models/course_parser.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_dimens.dart';

/// Explains, in the user's language, why a course could not be imported.
class ImportErrorDialog extends StatelessWidget {
  /// Creates the dialog for [error].
  const ImportErrorDialog({required this.error, super.key});

  /// Why the import failed.
  final Exception error;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final error = this.error;

    return AlertDialog(
      icon: const Icon(Icons.error_outline_rounded),
      title: Text(strings.importFailedTitle),
      content: switch (error) {
        CourseFormatException() => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _location(strings, error),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: AppSpacing.small),
            Text(_problem(strings, error)),
          ],
        ),
        _ => Text(strings.importFailedGeneric),
      },
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(strings.ok),
        ),
      ],
    );
  }

  static String _location(
    AppLocalizations strings,
    CourseFormatException error,
  ) => switch (error.lessonNumber) {
    final number? => strings.courseErrorInLesson(number),
    null => strings.courseErrorInCourse,
  };

  static String _problem(
    AppLocalizations strings,
    CourseFormatException error,
  ) {
    final field = error.field ?? '';
    final value = error.value ?? '';
    return switch (error.problem) {
      CourseFormatProblem.invalidJson => strings.courseErrorInvalidJson,
      CourseFormatProblem.notAnObject => strings.courseErrorNotAnObject,
      CourseFormatProblem.unsupportedSchemaVersion =>
        strings.courseErrorUnsupportedVersion(
          value,
          CourseParser.supportedSchemaVersion,
        ),
      CourseFormatProblem.missingField => strings.courseErrorMissingField(
        field,
      ),
      CourseFormatProblem.nullField => strings.courseErrorNullField(field),
      CourseFormatProblem.wrongType => strings.courseErrorWrongType(field),
      CourseFormatProblem.invalidId => strings.courseErrorInvalidId(value),
      CourseFormatProblem.emptyTitle => strings.courseErrorEmptyTitle,
      CourseFormatProblem.noLessons => strings.courseErrorNoLessons,
      CourseFormatProblem.duplicateLessonId =>
        strings.courseErrorDuplicateLessonId(value),
      CourseFormatProblem.invalidLanguageCode =>
        strings.courseErrorInvalidLanguageCode(value),
      CourseFormatProblem.missingTranslation =>
        strings.courseErrorMissingTranslation(field, value),
    };
  }
}
