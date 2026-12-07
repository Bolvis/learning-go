import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/ui/features/lesson/view_models/lesson_view_model.dart';

import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';

void main() {
  LessonViewModel create(String lessonId) => LessonViewModel(
    courseRepository: FakeCourseRepository(courses: [testCourse]),
    courseId: testCourse.id,
    lessonId: lessonId,
  );

  test('finds the lesson and its neighbours', () async {
    final viewModel = create('two');

    await viewModel.load();

    expect(viewModel.lesson?.title.resolve('en'), 'Lesson two');
    expect(viewModel.lessonIndex, 1);
    expect(viewModel.previousLessonId, 'one');
    expect(viewModel.nextLessonId, 'three');
  });

  test('has no previous lesson on the first and no next on the last', () async {
    final first = create('one');
    final last = create('three');

    await first.load();
    await last.load();

    expect(first.previousLessonId, isNull);
    expect(last.nextLessonId, isNull);
  });

  test('reveals hints one at a time, up to the last one', () async {
    final viewModel = create('two');
    await viewModel.load();

    viewModel
      ..revealNextHint()
      ..revealNextHint()
      ..revealNextHint();

    expect(viewModel.revealedHintCount, 2);
    expect(viewModel.canRevealHint, isFalse);
  });

  test('toggles the solution', () async {
    final viewModel = create('two');
    await viewModel.load();

    viewModel.toggleSolution();

    expect(viewModel.isSolutionVisible, isTrue);
  });

  test('has no lesson when the id is unknown', () async {
    final viewModel = create('missing');

    await viewModel.load();

    expect(viewModel.lesson, isNull);
    expect(viewModel.nextLessonId, isNull);
  });
}
