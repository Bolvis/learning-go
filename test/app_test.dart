import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/app.dart';
import 'package:learning_go/data/repositories/course_repository.dart';
import 'package:learning_go/routing/router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../testing/fakes/fake_course_repository.dart';
import '../testing/fixtures/course_fixtures.dart';

void main() {
  testWidgets('navigates from the course list to a lesson and onwards', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      Provider<CourseRepository>.value(
        value: FakeCourseRepository(courses: [testCourse]),
        child: LearningGoApp(router: createRouter()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text(testCourse.title));
    await tester.pumpAndSettle();
    expect(find.text('Lessons'), findsOneWidget);

    await tester.tap(find.text('Lesson two'));
    await tester.pumpAndSettle();
    expect(find.text('Lesson 2 of 3'), findsOneWidget);

    await tester.tap(find.text('Next lesson'));
    await tester.pumpAndSettle();
    expect(find.text('Lesson 3 of 3'), findsOneWidget);
  });
}
