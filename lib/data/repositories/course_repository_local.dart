import '../../domain/models/course.dart';
import '../../utils/result.dart';
import '../models/course_parser.dart';
import '../services/course_asset_service.dart';
import '../services/course_file_service.dart';
import '../services/course_storage_service.dart';
import 'course_repository.dart';

/// [CourseRepository] that keeps courses on the device (ADR-0016/0017).
class CourseRepositoryLocal implements CourseRepository {
  /// Creates the repository.
  CourseRepositoryLocal({
    required this._storageService,
    required this._fileService,
    required this._assetService,
    this._parser = const CourseParser(),
  });

  final CourseStorageService _storageService;
  final CourseFileService _fileService;
  final CourseAssetService _assetService;
  final CourseParser _parser;

  /// Parsed courses by id, so screens don't re-parse on every visit.
  final Map<String, Course> _cache = {};

  @override
  Future<Result<List<Course>>> getCourses() async {
    switch (await _storageService.loadCourseIds()) {
      case Err(:final error):
        return Result.error(error);
      case Ok(value: final ids):
        final courses = <Course>[];
        for (final id in ids) {
          if (await getCourse(id) case Ok(:final value)) {
            courses.add(value);
          }
        }
        return Result.ok(courses);
    }
  }

  @override
  Future<Result<Course>> getCourse(String id) async {
    if (_cache[id] case final cached?) {
      return Result.ok(cached);
    }
    switch (await _storageService.loadCourseJson(id)) {
      case Err(:final error):
        return Result.error(error);
      case Ok(value: final json):
        final parsed = _parser.parse(json);
        if (parsed case Ok(value: final course)) {
          _cache[id] = course;
        }
        return parsed;
    }
  }

  @override
  Future<Result<Course?>> importCourseFromFile() async {
    switch (await _fileService.pickCourseFile()) {
      case Err(:final error):
        return Result.error(error);
      case Ok(value: null):
        return const Result.ok(null);
      case Ok(value: final String json):
        return _import(json);
    }
  }

  @override
  Future<Result<Course>> importExampleCourse() async {
    switch (await _assetService.loadExampleCourse()) {
      case Err(:final error):
        return Result.error(error);
      case Ok(value: final json):
        return _import(json);
    }
  }

  @override
  Future<Result<void>> deleteCourse(String id) async {
    _cache.remove(id);
    return _storageService.deleteCourse(id);
  }

  Future<Result<Course>> _import(String json) async {
    switch (_parser.parse(json)) {
      case Err(:final error):
        return Result.error(error);
      case Ok(value: final course):
        switch (await _storageService.saveCourseJson(course.id, json)) {
          case Err(:final error):
            return Result.error(error);
          case Ok():
            _cache[course.id] = course;
            return Result.ok(course);
        }
    }
  }
}
