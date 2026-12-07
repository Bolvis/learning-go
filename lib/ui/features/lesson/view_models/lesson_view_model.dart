import 'package:flutter/foundation.dart';

import '../../../../data/repositories/course_repository.dart';
import '../../../../domain/models/course.dart';
import '../../../../domain/models/lesson.dart';
import '../../../../utils/result.dart';

/// State of the lesson screen: the lesson, revealed hints and solution.
class LessonViewModel extends ChangeNotifier {
  /// Creates the view model for lesson [lessonId] of course [courseId].
  LessonViewModel({
    required this._courseRepository,
    required this.courseId,
    required this.lessonId,
  });

  final CourseRepository _courseRepository;

  /// Id of the course the lesson belongs to.
  final String courseId;

  /// Id of the lesson shown.
  final String lessonId;

  Course? _course;

  /// The course, once loaded.
  Course? get course => _course;

  int _lessonIndex = -1;

  /// Zero-based position of the lesson in its course, or -1 if not found.
  int get lessonIndex => _lessonIndex;

  /// The lesson, once loaded; `null` if it does not exist.
  Lesson? get lesson => switch (_course) {
    final course? when _lessonIndex >= 0 => course.lessons[_lessonIndex],
    _ => null,
  };

  bool _isLoading = true;

  /// Whether the lesson is being loaded.
  bool get isLoading => _isLoading;

  int _revealedHintCount = 0;

  /// How many hints are visible.
  int get revealedHintCount => _revealedHintCount;

  /// Whether another hint can be revealed, in the language with the most
  /// hints. Views show at most as many hints as their language has.
  bool get canRevealHint {
    final translations = lesson?.hints.values.values ?? const <List<String>>[];
    final mostHints = translations.fold(
      0,
      (most, hints) => hints.length > most ? hints.length : most,
    );
    return _revealedHintCount < mostHints;
  }

  bool _isSolutionVisible = false;

  /// Whether the example solution is visible.
  bool get isSolutionVisible => _isSolutionVisible;

  /// Id of the previous lesson, or `null` on the first lesson.
  String? get previousLessonId => _lessonIdAt(_lessonIndex - 1);

  /// Id of the next lesson, or `null` on the last lesson.
  String? get nextLessonId => _lessonIdAt(_lessonIndex + 1);

  /// Loads the course and finds the lesson.
  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    switch (await _courseRepository.getCourse(courseId)) {
      case Ok(value: final course):
        _course = course;
        _lessonIndex = course.lessons.indexWhere(
          (lesson) => lesson.id == lessonId,
        );
      case Err():
        _course = null;
        _lessonIndex = -1;
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Shows the next hint.
  void revealNextHint() {
    if (!canRevealHint) {
      return;
    }
    _revealedHintCount++;
    notifyListeners();
  }

  /// Shows or hides the example solution.
  void toggleSolution() {
    _isSolutionVisible = !_isSolutionVisible;
    notifyListeners();
  }

  String? _lessonIdAt(int index) {
    final lessons = _course?.lessons;
    if (lessons == null || _lessonIndex < 0) {
      return null;
    }
    if (index < 0 || index >= lessons.length) {
      return null;
    }
    return lessons[index].id;
  }
}
