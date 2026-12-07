import 'package:file_selector/file_selector.dart';

import '../../utils/result.dart';

/// Lets the user pick a course file from their device (ADR-0016).
class CourseFileService {
  /// Creates the service.
  const CourseFileService();

  static const XTypeGroup _jsonFiles = XTypeGroup(
    label: 'JSON',
    extensions: ['json'],
    mimeTypes: ['application/json'],
    uniformTypeIdentifiers: ['public.json'],
    webWildCards: ['.json'],
  );

  /// Opens the system file picker and returns the chosen file's text, or
  /// `null` when the user cancels.
  Future<Result<String?>> pickCourseFile() async {
    try {
      final file = await openFile(acceptedTypeGroups: const [_jsonFiles]);
      if (file == null) {
        return const Result.ok(null);
      }
      return Result.ok(await file.readAsString());
    } on Exception catch (error) {
      return Result.error(error);
    }
  }
}
