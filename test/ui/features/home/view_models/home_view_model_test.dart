import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/course_format_exception.dart';
import 'package:learning_go/ui/features/home/view_models/home_view_model.dart';
import 'package:learning_go/ui/features/home/view_models/import_outcome.dart';
import 'package:learning_go/utils/result.dart';

import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';

void main() {
  late FakeCourseRepository repository;
  late HomeViewModel viewModel;

  setUp(() {
    repository = FakeCourseRepository();
    viewModel = HomeViewModel(courseRepository: repository);
  });

  test('is loading until load() completes', () async {
    expect(viewModel.isLoading, isTrue);

    await viewModel.load();

    expect(viewModel.isLoading, isFalse);
    expect(viewModel.courses, isEmpty);
  });

  test('exposes stored courses', () async {
    repository.courses.add(testCourse);

    await viewModel.load();

    expect(viewModel.courses, [testCourse]);
  });

  test('reports a loading error', () async {
    repository.loadError = Exception('disk on fire');

    await viewModel.load();

    expect(viewModel.hasError, isTrue);
  });

  test('a successful import refreshes the list', () async {
    repository.fileImportResult = const Result.ok(testCourse);

    final outcome = await viewModel.importCourse();

    expect(outcome, isA<ImportSucceeded>());
    expect(viewModel.courses, [testCourse]);
    expect(viewModel.isImporting, isFalse);
  });

  test('a cancelled import changes nothing', () async {
    final outcome = await viewModel.importCourse();

    expect(outcome, isA<ImportCancelled>());
    expect(viewModel.courses, isEmpty);
  });

  test('a failed import returns the error', () async {
    const error = CourseFormatException(CourseFormatProblem.noLessons);
    repository.fileImportResult = const Result.error(error);

    final outcome = await viewModel.importCourse();

    expect((outcome as ImportFailed).error, same(error));
  });

  test('imports the example course', () async {
    repository.exampleImportResult = const Result.ok(testCourse);

    final outcome = await viewModel.importExampleCourse();

    expect((outcome as ImportSucceeded).course, testCourse);
  });

  test('ignores a second import while one is running', () async {
    repository.fileImportResult = const Result.ok(testCourse);

    final first = viewModel.importCourse();
    final second = await viewModel.importCourse();
    await first;

    expect(second, isA<ImportCancelled>());
    expect(repository.fileImportCount, 1);
  });

  test('deletes a course', () async {
    repository.courses.add(testCourse);
    await viewModel.load();

    await viewModel.deleteCourse(testCourse.id);

    expect(viewModel.courses, isEmpty);
  });
}
