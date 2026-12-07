import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/course_not_found_exception.dart';
import 'package:learning_go/data/services/course_storage_service.dart';
import 'package:learning_go/utils/result.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  late CourseStorageService service;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    service = CourseStorageService(preferences: SharedPreferencesAsync());
  });

  test('starts empty', () async {
    expect(await service.loadCourseIds(), isA<Ok<List<String>>>());
    expect((await service.loadCourseIds() as Ok).value, isEmpty);
  });

  test('saves courses in import order and loads their JSON', () async {
    await service.saveCourseJson('a', '{"a": 1}');
    await service.saveCourseJson('b', '{"b": 2}');

    expect((await service.loadCourseIds() as Ok).value, ['a', 'b']);
    expect((await service.loadCourseJson('b') as Ok).value, '{"b": 2}');
  });

  test('re-saving a course replaces it and keeps its position', () async {
    await service.saveCourseJson('a', 'old');
    await service.saveCourseJson('b', 'b');
    await service.saveCourseJson('a', 'new');

    expect((await service.loadCourseIds() as Ok).value, ['a', 'b']);
    expect((await service.loadCourseJson('a') as Ok).value, 'new');
  });

  test('deletes a course', () async {
    await service.saveCourseJson('a', 'a');

    await service.deleteCourse('a');

    expect((await service.loadCourseIds() as Ok).value, isEmpty);
    final result = await service.loadCourseJson('a');
    expect((result as Err).error, isA<CourseNotFoundException>());
  });
}
