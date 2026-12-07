import 'package:learning_go/data/services/course_file_service.dart';
import 'package:learning_go/utils/result.dart';

/// [CourseFileService] that "picks" a preconfigured file.
class FakeCourseFileService implements CourseFileService {
  /// Creates the fake returning [result].
  FakeCourseFileService([this.result = const Result.ok(null)]);

  /// What [pickCourseFile] returns; `Ok(null)` means "cancelled".
  Result<String?> result;

  @override
  Future<Result<String?>> pickCourseFile() async => result;
}
