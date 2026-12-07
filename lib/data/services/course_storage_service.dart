import 'package:shared_preferences/shared_preferences.dart';

import '../../utils/result.dart';
import '../models/course_not_found_exception.dart';

/// Persists the original JSON text of imported courses (ADR-0017).
///
/// The only class allowed to touch `shared_preferences` for courses.
class CourseStorageService {
  /// Creates the service.
  CourseStorageService({required this._preferences});

  final SharedPreferencesAsync _preferences;

  static const String _idsKey = 'courses.ids';

  static String _courseKey(String id) => 'courses.json.$id';

  /// Ids of stored courses, in import order.
  Future<Result<List<String>>> loadCourseIds() async {
    try {
      final ids = await _preferences.getStringList(_idsKey);
      return Result.ok(ids ?? const []);
    } on Exception catch (error) {
      return Result.error(error);
    }
  }

  /// The stored JSON text of course [id].
  Future<Result<String>> loadCourseJson(String id) async {
    try {
      final json = await _preferences.getString(_courseKey(id));
      if (json == null) {
        return Result.error(CourseNotFoundException(id));
      }
      return Result.ok(json);
    } on Exception catch (error) {
      return Result.error(error);
    }
  }

  /// Stores [json] as course [id], replacing an existing course with the
  /// same id but keeping its position.
  Future<Result<void>> saveCourseJson(String id, String json) async {
    try {
      await _preferences.setString(_courseKey(id), json);
      final ids = await _preferences.getStringList(_idsKey) ?? const [];
      if (!ids.contains(id)) {
        await _preferences.setStringList(_idsKey, [...ids, id]);
      }
      return const Result.ok(null);
    } on Exception catch (error) {
      return Result.error(error);
    }
  }

  /// Removes course [id]. Removing a missing course is not an error.
  Future<Result<void>> deleteCourse(String id) async {
    try {
      final ids = await _preferences.getStringList(_idsKey) ?? const [];
      await _preferences.setStringList(_idsKey, [
        for (final storedId in ids)
          if (storedId != id) storedId,
      ]);
      await _preferences.remove(_courseKey(id));
      return const Result.ok(null);
    } on Exception catch (error) {
      return Result.error(error);
    }
  }
}
