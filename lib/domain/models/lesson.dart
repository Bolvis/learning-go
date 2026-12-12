import 'package:freezed_annotation/freezed_annotation.dart';

import 'localized.dart';
import 'output_check.dart';
import 'terminal_line.dart';

part 'lesson.freezed.dart';

/// A single lesson of a course: explanation, task and supporting code.
/// Every text may be translated (ADR-0020).
@freezed
abstract class Lesson with _$Lesson {
  /// Creates a lesson.
  const factory Lesson({
    required String id,
    required Localized<String> title,
    required Localized<String> explanation,
    required Localized<String> task,

    /// Code the learner starts from. Empty when there is none.
    required Localized<String> starterCode,

    /// Hints, meant to be revealed one at a time.
    required Localized<List<String>> hints,

    /// Example solution. Empty when the course provides none.
    required Localized<String> solution,

    /// What running a correct program looks like.
    required Localized<List<TerminalLine>> exampleRun,

    /// Cases the learner's program is checked against (ADR-0021). Empty
    /// when the lesson can't be checked.
    @Default(<OutputCheck>[]) List<OutputCheck> checks,
  }) = _Lesson;
}
