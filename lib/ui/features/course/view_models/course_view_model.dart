import 'package:flutter/foundation.dart';

import '../../../../data/repositories/course_repository.dart';
import '../../../../domain/models/course.dart';
import '../../../../utils/result.dart';

/// State of the course screen: one course and its lessons.
class CourseViewModel extends ChangeNotifier {
  /// Creates the view model for the course with [courseId].
  CourseViewModel({required this._courseRepository, required this.courseId});

  final CourseRepository _courseRepository;

  /// Id of the course shown.
  final String courseId;

  Course? _course;

  /// The course, once loaded.
  Course? get course => _course;

  bool _isLoading = true;

  /// Whether the course is being loaded.
  bool get isLoading => _isLoading;

  /// Loads the course.
  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    switch (await _courseRepository.getCourse(courseId)) {
      case Ok(:final value):
        _course = value;
      case Err():
        _course = null;
    }

    _isLoading = false;
    notifyListeners();
  }
}
