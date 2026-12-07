/// What is wrong with a course file. The UI turns each value into a
/// localized message (ADR-0019), so the data layer carries no display text.
enum CourseFormatProblem {
  /// The text is not valid JSON.
  invalidJson,

  /// The JSON is valid but not an object.
  notAnObject,

  /// `schemaVersion` is not supported; see [CourseFormatException.value].
  unsupportedSchemaVersion,

  /// A required field is missing; see [CourseFormatException.field].
  missingField,

  /// A field is `null`; see [CourseFormatException.field].
  nullField,

  /// A field has the wrong type; see [CourseFormatException.field].
  wrongType,

  /// An id has invalid characters; see [CourseFormatException.value].
  invalidId,

  /// A title is empty.
  emptyTitle,

  /// The course has no lessons.
  noLessons,

  /// Two lessons share an id; see [CourseFormatException.value].
  duplicateLessonId,

  /// A language code is not valid; see [CourseFormatException.value].
  invalidLanguageCode,

  /// A field lacks a translation into one of the course's declared
  /// `languages`; the language is [CourseFormatException.value].
  missingTranslation,
}

/// The error of a `Result` when a course file is not valid (ADR-0016).
class CourseFormatException implements Exception {
  /// Creates the exception.
  const CourseFormatException(
    this.problem, {
    this.lessonNumber,
    this.field,
    this.value,
  });

  /// What is wrong.
  final CourseFormatProblem problem;

  /// 1-based number of the lesson with the problem, or `null` when the
  /// problem is in the course itself.
  final int? lessonNumber;

  /// Name of the JSON field involved, if any.
  final String? field;

  /// The offending value (an id, a version…), if any.
  final String? value;

  @override
  String toString() =>
      'CourseFormatException(${problem.name}, lesson: $lessonNumber, '
      'field: $field, value: $value)';
}
