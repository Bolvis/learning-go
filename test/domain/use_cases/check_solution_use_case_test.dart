import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/go_not_installed_exception.dart';
import 'package:learning_go/domain/models/check_result.dart';
import 'package:learning_go/domain/models/program_run.dart';
import 'package:learning_go/domain/models/run_status.dart';
import 'package:learning_go/domain/use_cases/check_solution_use_case.dart';
import 'package:learning_go/utils/result.dart';

import '../../../testing/fakes/fake_code_runner_repository.dart';

void main() {
  late FakeCodeRunnerRepository codeRunner;
  late CheckSolutionUseCase checkSolution;

  const checks = [
    (input: 'Ala', expectedOutput: 'Hi Ala!'),
    (input: 'Bob', expectedOutput: 'Hi Bob!'),
  ];

  /// A program greeting whoever it is given.
  Result<ProgramRun> greeter(String input) => Result.ok(
    ProgramRun(status: RunStatus.finished, output: 'Hi $input!\n', exitCode: 0),
  );

  setUp(() {
    codeRunner = FakeCodeRunnerRepository();
    checkSolution = CheckSolutionUseCase(codeRunnerRepository: codeRunner);
  });

  Future<Result<CheckResult>> check({Future<void>? stop}) => checkSolution(
    programmingLanguage: 'go',
    code: 'package main',
    checks: checks,
    stop: stop,
  );

  group('outputMatches', () {
    bool matches(String expected, String actual) =>
        CheckSolutionUseCase.outputMatches(expected: expected, actual: actual);

    test('accepts the same output', () {
      expect(matches('Hi Ala!\nBye', 'Hi Ala!\nBye'), isTrue);
    });

    test('ignores Windows line endings, trailing spaces and blank lines', () {
      expect(matches('Hi Ala!\nBye', 'Hi Ala!  \r\nBye\r\n\n\n'), isTrue);
    });

    test('notices letter case, inner spaces and missing lines', () {
      expect(matches('Hi Ala!', 'hi Ala!'), isFalse);
      expect(matches('Hi Ala!', 'Hi  Ala!'), isFalse);
      expect(matches('Hi Ala!\nBye', 'Hi Ala!'), isFalse);
    });

    test('notices leading spaces and blank lines', () {
      expect(matches('Hi', ' Hi'), isFalse);
      expect(matches('Hi', '\nHi'), isFalse);
    });
  });

  test('passes when every check prints the expected output', () async {
    codeRunner.respond = greeter;

    final result = await check();

    expect(result, isA<Ok<CheckResult>>());
    expect(
      (result as Ok<CheckResult>).value,
      const CheckResult.passed(checkCount: 2),
    );
    expect(codeRunner.requests.map((request) => request.input), ['Ala', 'Bob']);
  });

  test('fails on the first check with other output, and stops there', () async {
    codeRunner.result = const Result.ok(
      ProgramRun(status: RunStatus.finished, output: 'Hi Ala!\n', exitCode: 0),
    );

    final result = await check();

    expect(
      (result as Ok<CheckResult>).value,
      const CheckResult.failed(
        checkNumber: 2,
        checkCount: 2,
        input: 'Bob',
        expectedOutput: 'Hi Bob!',
        run: ProgramRun(
          status: RunStatus.finished,
          output: 'Hi Ala!\n',
          exitCode: 0,
        ),
      ),
    );
  });

  test('fails when the program prints the right text but crashes', () async {
    codeRunner.result = const Result.ok(
      ProgramRun(status: RunStatus.finished, output: 'Hi Ala!\n', exitCode: 2),
    );

    final result = await check();

    expect((result as Ok<CheckResult>).value, isA<CheckFailed>());
    expect(codeRunner.requests, hasLength(1));
  });

  test('fails without comparing when the code does not compile', () async {
    codeRunner.result = const Result.ok(
      ProgramRun(status: RunStatus.compileError, errors: 'oops'),
    );

    final result = await check();

    expect(
      (result as Ok<CheckResult>).value,
      isA<CheckFailed>().having(
        (failed) => failed.run.status,
        'run status',
        RunStatus.compileError,
      ),
    );
    expect(codeRunner.requests, hasLength(1));
  });

  test('ends with a stopped run when stopped', () async {
    codeRunner.gate = Completer<void>();
    final stop = Completer<void>();

    final checking = check(stop: stop.future);
    stop.complete();
    final result = await checking;

    expect(
      (result as Ok<CheckResult>).value,
      isA<CheckFailed>().having(
        (failed) => failed.run.status,
        'run status',
        RunStatus.stopped,
      ),
    );
  });

  test('returns the error when the code cannot run', () async {
    codeRunner.result = const Result.error(GoNotInstalledException());

    final result = await check();

    expect(
      result,
      isA<Err<CheckResult>>().having(
        (err) => err.error,
        'error',
        isA<GoNotInstalledException>(),
      ),
    );
  });
}
