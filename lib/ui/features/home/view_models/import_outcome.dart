import '../../../../domain/models/course.dart';

/// What happened when the user tried to import a course.
sealed class ImportOutcome {
  const ImportOutcome();
}

/// The course was imported (or replaced).
final class ImportSucceeded extends ImportOutcome {
  /// Creates the outcome.
  const ImportSucceeded(this.course);

  /// The imported course.
  final Course course;
}

/// The user closed the file picker without choosing a file.
final class ImportCancelled extends ImportOutcome {
  /// Creates the outcome.
  const ImportCancelled();
}

/// The file could not be imported; [error] says why.
final class ImportFailed extends ImportOutcome {
  /// Creates the outcome.
  const ImportFailed(this.error);

  /// Usually a `CourseFormatException`; anything else is unexpected.
  final Exception error;
}
