import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../../../data/repositories/code_runner_repository.dart';
import '../../../../data/repositories/course_repository.dart';
import '../../../../domain/models/check_result.dart';
import '../../../../domain/models/course.dart';
import '../../../../domain/models/lesson.dart';
import '../../../../domain/models/program_run.dart';
import '../../../../domain/use_cases/check_solution_use_case.dart';
import '../../../../utils/result.dart';

/// State of the lesson screen: the lesson, revealed hints, solution,
/// running the learner's code (ADR-0014) and checking it (ADR-0021).
class LessonViewModel extends ChangeNotifier {
  /// Creates the view model for lesson [lessonId] of course [courseId].
  LessonViewModel({
    required this._courseRepository,
    required this._codeRunnerRepository,
    required this._checkSolutionUseCase,
    required this.courseId,
    required this.lessonId,
  });

  final CourseRepository _courseRepository;

  final CodeRunnerRepository _codeRunnerRepository;

  final CheckSolutionUseCase _checkSolutionUseCase;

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

  /// Whether the learner can run code of this course on this device.
  bool get canRunCode => switch (_course) {
    final course? => _codeRunnerRepository.canRun(course.programmingLanguage),
    null => false,
  };

  /// Whether the lesson has checks the learner's code can be checked
  /// against, on this device.
  bool get canCheck => canRunCode && (lesson?.checks.isNotEmpty ?? false);

  bool _isRunning = false;

  /// Whether the learner's program is being built or run, also while it
  /// is checked.
  bool get isRunning => _isRunning;

  bool _isChecking = false;

  /// Whether the learner's program is being checked.
  bool get isChecking => _isChecking;

  ProgramRun? _lastRun;

  /// The result of the latest run, if it got as far as building.
  ProgramRun? get lastRun => _lastRun;

  CheckResult? _lastCheck;

  /// The result of the latest check, if the code could run.
  CheckResult? get lastCheck => _lastCheck;

  Exception? _runError;

  /// Why the latest run or check could not even start, e.g. no Go
  /// installed.
  Exception? get runError => _runError;

  Completer<void>? _stopSignal;

  bool _isDisposed = false;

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

  /// Builds and runs [code], feeding it [input] as if typed.
  Future<void> run({required String code, String input = ''}) async {
    final course = _course;
    if (course == null || _isRunning) {
      return;
    }
    final stopSignal = _start(isChecking: false);

    final result = await _codeRunnerRepository.run(
      programmingLanguage: course.programmingLanguage,
      code: code,
      input: input,
      stop: stopSignal,
    );
    switch (result) {
      case Ok(value: final run):
        _lastRun = run;
      case Err(:final error):
        _runError = error;
    }

    _finish();
  }

  /// Checks [code] against the lesson's checks in [language] (ADR-0021).
  Future<void> check({required String code, required String language}) async {
    final course = _course;
    final checks = lesson?.checks ?? const [];
    if (course == null || checks.isEmpty || _isRunning) {
      return;
    }
    final stopSignal = _start(isChecking: true);

    final result = await _checkSolutionUseCase(
      programmingLanguage: course.programmingLanguage,
      code: code,
      checks: [
        for (final check in checks)
          (
            input: check.input.resolve(language),
            expectedOutput: check.expectedOutput.resolve(language),
          ),
      ],
      stop: stopSignal,
    );
    switch (result) {
      case Ok(value: final checkResult):
        _lastCheck = checkResult;
      case Err(:final error):
        _runError = error;
    }

    _finish();
  }

  /// Clears earlier results and returns the signal stopping the program.
  Future<void> _start({required bool isChecking}) {
    final stopSignal = Completer<void>();
    _stopSignal = stopSignal;
    _isRunning = true;
    _isChecking = isChecking;
    _lastRun = null;
    _lastCheck = null;
    _runError = null;
    notifyListeners();
    return stopSignal.future;
  }

  void _finish() {
    _stopSignal = null;
    _isRunning = false;
    _isChecking = false;
    // The learner may leave the lesson while the program runs.
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  /// Stops the running program.
  void stopRun() {
    final stopSignal = _stopSignal;
    if (stopSignal != null && !stopSignal.isCompleted) {
      stopSignal.complete();
    }
  }

  @override
  void dispose() {
    _isDisposed = true;
    stopRun();
    super.dispose();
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
