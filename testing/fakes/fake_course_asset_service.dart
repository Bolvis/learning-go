import 'package:learning_go/data/services/course_asset_service.dart';
import 'package:learning_go/utils/result.dart';

/// [CourseAssetService] returning a preconfigured example course.
class FakeCourseAssetService implements CourseAssetService {
  /// Creates the fake returning [result].
  FakeCourseAssetService(this.result);

  /// What [loadExampleCourse] returns.
  Result<String> result;

  @override
  Future<Result<String>> loadExampleCourse() async => result;
}
