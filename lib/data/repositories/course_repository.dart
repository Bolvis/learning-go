import '../../domain/models/course.dart';
import '../../utils/result.dart';

/// Single source of truth for courses.
abstract class CourseRepository {
  /// All stored courses, in import order. Courses that can no longer be
  /// read are skipped.
  Future<Result<List<Course>>> getCourses();

  /// The course with [id].
  Future<Result<Course>> getCourse(String id);

  /// Asks the user for a course file and imports it. Returns `null` when
  /// the user cancels. An existing course with the same id is replaced.
  Future<Result<Course?>> importCourseFromFile();

  /// Imports the example course bundled with the app.
  Future<Result<Course>> importExampleCourse();

  /// Removes the course with [id].
  Future<Result<void>> deleteCourse(String id);
}
