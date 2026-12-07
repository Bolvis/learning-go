import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/course_parser.dart';
import 'package:learning_go/data/services/course_asset_service.dart';
import 'package:learning_go/utils/result.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the bundled example course is a valid course', () async {
    final json = await rootBundle.loadString(
      CourseAssetService.exampleCoursePath,
    );

    final result = const CourseParser().parse(json);

    switch (result) {
      case Ok(value: final course):
        expect(course.lessons, hasLength(4));
        // The parser has checked every field has all of these (ADR-0020).
        expect(course.languages, ['pl', 'en', 'ru']);
      case Err(:final error):
        fail('The example course is invalid: $error');
    }
  });
}
