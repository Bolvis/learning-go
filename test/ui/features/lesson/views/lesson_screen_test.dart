import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/ui/features/lesson/view_models/lesson_view_model.dart';
import 'package:learning_go/ui/features/lesson/views/lesson_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';
import '../../../../../testing/test_app.dart';

void main() {
  Future<LessonViewModel> pumpLesson(
    WidgetTester tester,
    String lessonId, {
    Course course = testCourse,
    Locale locale = const Locale('en'),
  }) async {
    final viewModel = LessonViewModel(
      courseRepository: FakeCourseRepository(courses: [course]),
      courseId: course.id,
      lessonId: lessonId,
    );
    await viewModel.load();
    // A tall window so the whole lesson is built.
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      testApp(LessonScreen(viewModel: viewModel), locale: locale),
    );
    return viewModel;
  }

  testWidgets('shows the lesson sections', (tester) async {
    await pumpLesson(tester, 'two');

    expect(find.text('Lesson two'), findsOneWidget);
    expect(find.text('Lesson 2 of 3'), findsOneWidget);
    expect(find.text('Second explanation.'), findsOneWidget);
    expect(find.text('Second task.'), findsOneWidget);
    expect(find.text('package main'), findsOneWidget);
    expect(find.text('› Ala'), findsOneWidget);
    expect(find.text('Previous lesson'), findsOneWidget);
    expect(find.text('Next lesson'), findsOneWidget);
  });

  testWidgets('reveals hints one by one', (tester) async {
    await pumpLesson(tester, 'two');
    expect(find.text('Hint one'), findsNothing);

    await tester.tap(find.text('Show a hint'));
    await tester.pump();
    expect(find.text('Hint one'), findsOneWidget);
    expect(find.text('Hint two'), findsNothing);

    await tester.tap(find.text('Show a hint'));
    await tester.pump();
    expect(find.text('Hint two'), findsOneWidget);
    expect(find.text('Show a hint'), findsNothing);
  });

  testWidgets('shows and hides the solution', (tester) async {
    await pumpLesson(tester, 'two');
    expect(find.text('func main() {}'), findsNothing);

    await tester.tap(find.text('Show solution'));
    await tester.pump();
    expect(find.text('func main() {}'), findsOneWidget);

    await tester.tap(find.text('Hide solution'));
    await tester.pump();
    expect(find.text('func main() {}'), findsNothing);
  });

  testWidgets('hides empty sections and navigation at the edges', (
    tester,
  ) async {
    await pumpLesson(tester, 'one');

    expect(find.text('Starter code'), findsNothing);
    expect(find.text('Hints'), findsNothing);
    expect(find.text('Previous lesson'), findsNothing);
    expect(find.text('Next lesson'), findsOneWidget);
  });

  testWidgets('explains when the lesson does not exist', (tester) async {
    await pumpLesson(tester, 'missing');

    expect(find.text('This lesson could not be found.'), findsOneWidget);
  });

  group('one language per screen (ADR-0020)', () {
    testWidgets('shows content and labels in the app language', (tester) async {
      await pumpLesson(
        tester,
        'only',
        course: polishRussianCourse,
        locale: const Locale('ru'),
      );
      await tester.tap(find.text('Показать подсказку'));
      await tester.pump();

      expect(find.text('Урок'), findsOneWidget);
      expect(find.text('Твоё задание'), findsOneWidget);
      expect(find.text('Задание'), findsOneWidget);
      expect(find.text('Подсказка'), findsOneWidget);
      expect(find.text('Zadanie'), findsNothing);
    });

    testWidgets('switches labels to the course language when the course '
        'lacks the app language', (tester) async {
      await pumpLesson(tester, 'only', course: polishRussianCourse);

      expect(find.text('Zadanie'), findsOneWidget);
      expect(find.text('Twoje zadanie'), findsOneWidget);
      expect(find.text('Your task'), findsNothing);
      expect(find.text('Lekcja 1 z 1'), findsOneWidget);
    });
  });
}
