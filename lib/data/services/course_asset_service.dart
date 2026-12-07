import 'package:flutter/services.dart';

import '../../utils/result.dart';

/// Reads course files bundled with the app in `assets/courses/`.
class CourseAssetService {
  /// Creates the service.
  const CourseAssetService({required this._bundle});

  /// Path of the bundled example course.
  static const String exampleCoursePath = 'assets/courses/go-basics.json';

  final AssetBundle _bundle;

  /// The JSON text of the bundled example course.
  Future<Result<String>> loadExampleCourse() async {
    try {
      return Result.ok(
        await _bundle.loadString(exampleCoursePath, cache: false),
      );
    } on Exception catch (error) {
      return Result.error(error);
    }
  }
}
