import 'package:flutter_test/flutter_test.dart';

import '../../../testing/fixtures/course_fixtures.dart';

void main() {
  test('a course is shown in the app language when it has it', () {
    expect(polishRussianCourse.contentLanguage('ru'), 'ru');
  });

  test('otherwise in its first language', () {
    expect(polishRussianCourse.contentLanguage('en'), 'pl');
  });

  test('a course without declared languages follows the app', () {
    expect(testCourse.contentLanguage('ru'), 'ru');
  });
}
