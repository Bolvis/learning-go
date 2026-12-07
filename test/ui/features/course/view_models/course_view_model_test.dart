import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/ui/features/course/view_models/course_view_model.dart';

import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';

void main() {
  test('loads the course', () async {
    final viewModel = CourseViewModel(
      courseRepository: FakeCourseRepository(courses: [testCourse]),
      courseId: testCourse.id,
    );

    await viewModel.load();

    expect(viewModel.isLoading, isFalse);
    expect(viewModel.course, testCourse);
  });

  test('has no course when the id is unknown', () async {
    final viewModel = CourseViewModel(
      courseRepository: FakeCourseRepository(),
      courseId: 'missing',
    );

    await viewModel.load();

    expect(viewModel.course, isNull);
  });
}
