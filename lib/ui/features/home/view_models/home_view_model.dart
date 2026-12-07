import 'package:flutter/foundation.dart';

import '../../../../data/repositories/course_repository.dart';
import '../../../../domain/models/course.dart';
import '../../../../utils/result.dart';
import 'import_outcome.dart';

/// State of the home screen: the list of imported courses.
class HomeViewModel extends ChangeNotifier {
  /// Creates the view model.
  HomeViewModel({required this._courseRepository});

  final CourseRepository _courseRepository;

  List<Course> _courses = const [];

  /// Imported courses, in import order.
  List<Course> get courses => _courses;

  bool _isLoading = true;

  /// Whether the course list is being loaded.
  bool get isLoading => _isLoading;

  bool _hasError = false;

  /// Whether loading the course list failed.
  bool get hasError => _hasError;

  bool _isImporting = false;

  /// Whether an import is in progress; import buttons are disabled.
  bool get isImporting => _isImporting;

  /// Loads the course list.
  Future<void> load() async {
    _isLoading = true;
    _hasError = false;
    notifyListeners();

    switch (await _courseRepository.getCourses()) {
      case Ok(:final value):
        _courses = value;
      case Err():
        _hasError = true;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Lets the user pick a course file and imports it.
  Future<ImportOutcome> importCourse() =>
      _import(_courseRepository.importCourseFromFile);

  /// Imports the example course bundled with the app.
  Future<ImportOutcome> importExampleCourse() =>
      _import(_courseRepository.importExampleCourse);

  /// Deletes the course with [id] and refreshes the list.
  Future<void> deleteCourse(String id) async {
    await _courseRepository.deleteCourse(id);
    await load();
  }

  Future<ImportOutcome> _import(
    Future<Result<Course?>> Function() importAction,
  ) async {
    if (_isImporting) {
      return const ImportCancelled();
    }
    _isImporting = true;
    notifyListeners();

    final ImportOutcome outcome;
    switch (await importAction()) {
      case Ok(value: null):
        outcome = const ImportCancelled();
      case Ok(value: final Course course):
        outcome = ImportSucceeded(course);
      case Err(:final error):
        outcome = ImportFailed(error);
    }

    _isImporting = false;
    if (outcome is ImportSucceeded) {
      await load();
    } else {
      notifyListeners();
    }
    return outcome;
  }
}
