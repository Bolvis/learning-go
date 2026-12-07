import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/course_format_exception.dart';
import 'package:learning_go/data/repositories/course_repository_local.dart';
import 'package:learning_go/data/services/course_storage_service.dart';
import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/utils/result.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import '../../../testing/fakes/fake_course_asset_service.dart';
import '../../../testing/fakes/fake_course_file_service.dart';
import '../../../testing/fixtures/course_fixtures.dart';

void main() {
  late FakeCourseFileService fileService;
  late FakeCourseAssetService assetService;

  CourseRepositoryLocal createRepository() => CourseRepositoryLocal(
    storageService: CourseStorageService(preferences: SharedPreferencesAsync()),
    fileService: fileService,
    assetService: assetService,
  );

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    fileService = FakeCourseFileService();
    assetService = FakeCourseAssetService(const Result.ok(validCourseJson));
  });

  test('returns null when the user cancels the file picker', () async {
    final repository = createRepository();

    final result = await repository.importCourseFromFile();

    expect((result as Ok).value, isNull);
    expect((await repository.getCourses() as Ok).value, isEmpty);
  });

  test('imports a picked file and keeps it after a restart', () async {
    fileService.result = const Result.ok(validCourseJson);

    final imported = await createRepository().importCourseFromFile();

    expect((imported as Ok<Course?>).value?.id, 'test-course');
    // A new repository simulates the next app start.
    final courses = await createRepository().getCourses();
    expect(
      (courses as Ok<List<Course>>).value.single.title.resolve('en'),
      'Test course',
    );
  });

  test('does not store an invalid file', () async {
    fileService.result = const Result.ok('{ broken');
    final repository = createRepository();

    final result = await repository.importCourseFromFile();

    expect((result as Err).error, isA<CourseFormatException>());
    expect((await repository.getCourses() as Ok).value, isEmpty);
  });

  test('passes on file picker errors', () async {
    fileService.result = Result.error(Exception('no permission'));

    final result = await createRepository().importCourseFromFile();

    expect(result, isA<Err<Course?>>());
  });

  test('imports the example course', () async {
    final repository = createRepository();

    final result = await repository.importExampleCourse();

    expect((result as Ok<Course>).value.id, 'test-course');
    expect(await repository.getCourse('test-course'), isA<Ok<Course>>());
  });

  test('deletes a course', () async {
    final repository = createRepository();
    await repository.importExampleCourse();

    await repository.deleteCourse('test-course');

    expect((await repository.getCourses() as Ok).value, isEmpty);
    expect(await repository.getCourse('test-course'), isA<Err<Course>>());
  });
}
