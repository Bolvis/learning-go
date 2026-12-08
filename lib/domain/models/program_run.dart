import 'package:freezed_annotation/freezed_annotation.dart';

import 'run_status.dart';

part 'program_run.freezed.dart';

/// What happened when the learner's program was built and run (ADR-0014).
@freezed
abstract class ProgramRun with _$ProgramRun {
  /// Creates a run result.
  const factory ProgramRun({
    required RunStatus status,

    /// What the program printed (stdout).
    @Default('') String output,

    /// Compiler messages for [RunStatus.compileError], otherwise what the
    /// program printed as errors (stderr).
    @Default('') String errors,

    /// The program's exit code; `null` when it never ran to the end.
    int? exitCode,

    /// Whether the output was cut off because the program printed too
    /// much.
    @Default(false) bool isTruncated,
  }) = _ProgramRun;
}
