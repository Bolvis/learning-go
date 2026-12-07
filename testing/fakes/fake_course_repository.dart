import 'package:learning_go/data/models/course_not_found_exception.dart';
import 'package:learning_go/data/repositories/course_repository.dart';
import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/utils/result.dart';

/// In-memory [CourseRepository]; configure the public fields per test.
class FakeCourseRepository implements CourseRepository {
  /// Creates the fake holding [courses].
  FakeCourseRepository({List<Course> courses = const []})
    : courses = [...courses];

  /// Stored courses.
  final List<Course> courses;

  /// When set, [getCourses] fails with it.
  Exception? loadError;

  /// What [importCourseFromFile] returns.
  Result<Course?> fileImportResult = const Result.ok(null);

  /// What [importExampleCourse] returns.
  Result<Course>? exampleImportResult;

  /// How often [importCourseFromFile] was called.
  int fileImportCount = 0;

  @override
  Future<Result<List<Course>>> getCourses() async {
    if (loadError case final error?) {
      return Result.error(error);
    }
    return Result.ok(List.unmodifiable(courses));
  }

  @override
  Future<Result<Course>> getCourse(String id) async {
    for (final course in courses) {
      if (course.id == id) {
        return Result.ok(course);
      }
    }
    return Result.error(CourseNotFoundException(id));
  }

  @override
  Future<Result<Course?>> importCourseFromFile() async {
    fileImportCount++;
    final result = fileImportResult;
    if (result case Ok(value: final Course course)) {
      _store(course);
    }
    return result;
  }

  @override
  Future<Result<Course>> importExampleCourse() async {
    final result = exampleImportResult;
    if (result == null) {
      return Result.error(Exception('exampleImportResult not configured'));
    }
    if (result case Ok(value: final course)) {
      _store(course);
    }
    return result;
  }

  @override
  Future<Result<void>> deleteCourse(String id) async {
    courses.removeWhere((course) => course.id == id);
    return const Result.ok(null);
  }

  void _store(Course course) {
    courses
      ..removeWhere((stored) => stored.id == course.id)
      ..add(course);
  }
}
