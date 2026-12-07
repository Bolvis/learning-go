/// The error of a `Result` when no course with [courseId] is stored.
class CourseNotFoundException implements Exception {
  /// Creates the exception.
  const CourseNotFoundException(this.courseId);

  /// The id that was looked up.
  final String courseId;

  @override
  String toString() => 'CourseNotFoundException($courseId)';
}
