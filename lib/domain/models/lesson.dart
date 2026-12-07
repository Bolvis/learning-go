import 'package:freezed_annotation/freezed_annotation.dart';

import 'terminal_line.dart';

part 'lesson.freezed.dart';

/// A single lesson of a [Course]: explanation, task and supporting code.
@freezed
abstract class Lesson with _$Lesson {
  /// Creates a lesson.
  const factory Lesson({
    required String id,
    required String title,
    required String explanation,
    required String task,

    /// Code the learner starts from. Empty when there is none.
    required String starterCode,

    /// Hints, meant to be revealed one at a time.
    required List<String> hints,

    /// Example solution. Empty when the course provides none.
    required String solution,

    /// What running a correct program looks like.
    required List<TerminalLine> exampleRun,
  }) = _Lesson;
}
