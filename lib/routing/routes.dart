/// Route paths and parameter names (ADR-0006). Never write route strings
/// anywhere else.
abstract final class Routes {
  /// Course list.
  static const String home = '/';

  /// Name of the course id path parameter.
  static const String courseIdParameter = 'courseId';

  /// Name of the lesson id path parameter.
  static const String lessonIdParameter = 'lessonId';

  /// Course route pattern, relative to [home].
  static const String coursePattern = 'courses/:$courseIdParameter';

  /// Lesson route pattern, relative to the course route.
  static const String lessonPattern = 'lessons/:$lessonIdParameter';

  /// Location of the course with [courseId].
  static String course(String courseId) => '/courses/$courseId';

  /// Location of lesson [lessonId] in course [courseId].
  static String lesson(String courseId, String lessonId) =>
      '/courses/$courseId/lessons/$lessonId';
}
