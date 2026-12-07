import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/ui/features/course/view_models/course_view_model.dart';
import 'package:learning_go/ui/features/course/views/course_screen.dart';

import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';
import '../../../../../testing/test_app.dart';

void main() {
  testWidgets('shows the course and its numbered lessons', (tester) async {
    final viewModel = CourseViewModel(
      courseRepository: FakeCourseRepository(courses: [testCourse]),
      courseId: testCourse.id,
    );
    await viewModel.load();

    await tester.pumpWidget(testApp(CourseScreen(viewModel: viewModel)));

    expect(find.text(testCourse.title), findsOneWidget);
    expect(find.text('Lessons'), findsOneWidget);
    expect(find.text('Lesson two'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('explains when the course does not exist', (tester) async {
    final viewModel = CourseViewModel(
      courseRepository: FakeCourseRepository(),
      courseId: 'missing',
    );
    await viewModel.load();

    await tester.pumpWidget(testApp(CourseScreen(viewModel: viewModel)));

    expect(find.text('This course could not be found.'), findsOneWidget);
  });
}
