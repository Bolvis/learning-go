import 'package:freezed_annotation/freezed_annotation.dart';

import 'program_run.dart';

part 'check_result.freezed.dart';

/// How checking the learner's program against a lesson's checks went
/// (ADR-0021).
@freezed
sealed class CheckResult with _$CheckResult {
  /// The program passed all [checkCount] checks.
  const factory CheckResult.passed({required int checkCount}) = CheckPassed;

  /// The program failed check number [checkNumber] (1-based) of
  /// [checkCount]; later checks were not run.
  const factory CheckResult.failed({
    required int checkNumber,
    required int checkCount,

    /// What was typed into the program.
    required String input,

    /// What a correct program prints.
    required String expectedOutput,

    /// What happened when the program ran with [input].
    required ProgramRun run,
  }) = CheckFailed;
}
