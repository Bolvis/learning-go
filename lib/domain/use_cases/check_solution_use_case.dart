import '../../data/repositories/code_runner_repository.dart';
import '../../utils/result.dart';
import '../models/check_result.dart';
import '../models/program_run.dart';
import '../models/run_status.dart';

/// Checks the learner's program: runs it once per check and compares
/// what it prints with the expected output (ADR-0021).
class CheckSolutionUseCase {
  /// Creates the use case.
  const CheckSolutionUseCase({required this._codeRunnerRepository});

  final CodeRunnerRepository _codeRunnerRepository;

  /// Runs [code] with the input of each of [checks], in order, and stops
  /// at the first one it fails. Completing [stop] stops the running
  /// program; the result then is a failure with a stopped run.
  ///
  /// Returns an error when the code can't run at all, e.g. without Go.
  Future<Result<CheckResult>> call({
    required String programmingLanguage,
    required String code,
    required List<({String input, String expectedOutput})> checks,
    Future<void>? stop,
  }) async {
    for (final (index, check) in checks.indexed) {
      final result = await _codeRunnerRepository.run(
        programmingLanguage: programmingLanguage,
        code: code,
        input: check.input,
        stop: stop,
      );
      switch (result) {
        case Err(:final error):
          return Result.error(error);
        case Ok(value: final run) when !passes(run, check.expectedOutput):
          return Result.ok(
            CheckResult.failed(
              checkNumber: index + 1,
              checkCount: checks.length,
              input: check.input,
              expectedOutput: check.expectedOutput,
              run: run,
            ),
          );
        case Ok():
          break;
      }
    }
    return Result.ok(CheckResult.passed(checkCount: checks.length));
  }

  /// Whether [run] finished normally and printed [expectedOutput].
  static bool passes(ProgramRun run, String expectedOutput) =>
      run.status == RunStatus.finished &&
      run.exitCode == 0 &&
      !run.isTruncated &&
      outputMatches(expected: expectedOutput, actual: run.output);

  /// Whether [actual] output is [expected], ignoring Windows line
  /// endings, spaces at the end of lines and blank lines at the end.
  static bool outputMatches({
    required String expected,
    required String actual,
  }) => _normalize(expected) == _normalize(actual);

  static String _normalize(String output) => output
      .replaceAll('\r\n', '\n')
      .split('\n')
      .map((line) => line.trimRight())
      .join('\n')
      .trimRight();
}
