import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/go_not_installed_exception.dart';
import 'package:learning_go/domain/models/check_result.dart';
import 'package:learning_go/domain/models/program_run.dart';
import 'package:learning_go/domain/models/run_status.dart';
import 'package:learning_go/domain/use_cases/check_solution_use_case.dart';
import 'package:learning_go/ui/features/lesson/view_models/lesson_view_model.dart';
import 'package:learning_go/utils/result.dart';

import '../../../../../testing/fakes/fake_code_runner_repository.dart';
import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';

void main() {
  late FakeCodeRunnerRepository codeRunner;

  setUp(() => codeRunner = FakeCodeRunnerRepository());

  LessonViewModel create(String lessonId) => LessonViewModel(
    courseRepository: FakeCourseRepository(courses: [testCourse]),
    codeRunnerRepository: codeRunner,
    checkSolutionUseCase: CheckSolutionUseCase(
      codeRunnerRepository: codeRunner,
    ),
    courseId: testCourse.id,
    lessonId: lessonId,
  );

  test('finds the lesson and its neighbours', () async {
    final viewModel = create('two');

    await viewModel.load();

    expect(viewModel.lesson?.title.resolve('en'), 'Lesson two');
    expect(viewModel.lessonIndex, 1);
    expect(viewModel.previousLessonId, 'one');
    expect(viewModel.nextLessonId, 'three');
  });

  test('has no previous lesson on the first and no next on the last', () async {
    final first = create('one');
    final last = create('three');

    await first.load();
    await last.load();

    expect(first.previousLessonId, isNull);
    expect(last.nextLessonId, isNull);
  });

  test('reveals hints one at a time, up to the last one', () async {
    final viewModel = create('two');
    await viewModel.load();

    viewModel
      ..revealNextHint()
      ..revealNextHint()
      ..revealNextHint();

    expect(viewModel.revealedHintCount, 2);
    expect(viewModel.canRevealHint, isFalse);
  });

  test('toggles the solution', () async {
    final viewModel = create('two');
    await viewModel.load();

    viewModel.toggleSolution();

    expect(viewModel.isSolutionVisible, isTrue);
  });

  test('has no lesson when the id is unknown', () async {
    final viewModel = create('missing');

    await viewModel.load();

    expect(viewModel.lesson, isNull);
    expect(viewModel.nextLessonId, isNull);
  });

  group('running code', () {
    test('can run code only once the course is loaded', () async {
      final viewModel = create('two');
      expect(viewModel.canRunCode, isFalse);

      await viewModel.load();

      expect(viewModel.canRunCode, isTrue);
    });

    test('cannot run code where the repository cannot', () async {
      codeRunner.isSupported = false;
      final viewModel = create('two');

      await viewModel.load();

      expect(viewModel.canRunCode, isFalse);
    });

    test('runs the code with the input and keeps the result', () async {
      final viewModel = create('two');
      await viewModel.load();

      await viewModel.run(code: 'package main', input: 'Ala');

      expect(codeRunner.lastRequest, (code: 'package main', input: 'Ala'));
      expect(viewModel.lastRun?.output, 'Hello\n');
      expect(viewModel.runError, isNull);
      expect(viewModel.isRunning, isFalse);
    });

    test('keeps the error when the code cannot run', () async {
      codeRunner.result = const Result.error(GoNotInstalledException());
      final viewModel = create('two');
      await viewModel.load();

      await viewModel.run(code: 'package main');

      expect(viewModel.runError, isA<GoNotInstalledException>());
      expect(viewModel.lastRun, isNull);
    });

    test('is running until the program ends, and can be stopped', () async {
      codeRunner.gate = Completer<void>();
      final viewModel = create('two');
      await viewModel.load();

      final running = viewModel.run(code: 'package main');
      expect(viewModel.isRunning, isTrue);
      viewModel.stopRun();
      await running;

      expect(viewModel.isRunning, isFalse);
      expect(viewModel.lastRun, const ProgramRun(status: RunStatus.stopped));
    });

    test('clears the previous result when running again', () async {
      final viewModel = create('two');
      await viewModel.load();
      await viewModel.run(code: 'package main');
      codeRunner.gate = Completer<void>();

      final running = viewModel.run(code: 'package main');

      expect(viewModel.lastRun, isNull);
      codeRunner.gate?.complete();
      await running;
    });
  });

  group('checking code', () {
    Result<ProgramRun> greeter(String input) => Result.ok(
      ProgramRun(
        status: RunStatus.finished,
        output: 'Name?\nHi $input!\n',
        exitCode: 0,
      ),
    );

    test('can check only lessons with checks', () async {
      final withChecks = create('two');
      final withoutChecks = create('one');

      await withChecks.load();
      await withoutChecks.load();

      expect(withChecks.canCheck, isTrue);
      expect(withoutChecks.canCheck, isFalse);
    });

    test('cannot check where code cannot run', () async {
      codeRunner.isSupported = false;
      final viewModel = create('two');

      await viewModel.load();

      expect(viewModel.canCheck, isFalse);
    });

    test('checks the code with the input of every check', () async {
      codeRunner.respond = greeter;
      final viewModel = create('two');
      await viewModel.load();

      await viewModel.check(code: 'package main', language: 'en');

      expect(codeRunner.requests, [
        (code: 'package main', input: 'Ala'),
        (code: 'package main', input: 'Bob'),
      ]);
      expect(viewModel.lastCheck, const CheckResult.passed(checkCount: 2));
      expect(viewModel.isChecking, isFalse);
      expect(viewModel.isRunning, isFalse);
    });

    test('keeps the failed check', () async {
      final viewModel = create('two');
      await viewModel.load();

      await viewModel.check(code: 'package main', language: 'en');

      expect(
        viewModel.lastCheck,
        isA<CheckFailed>()
            .having((failed) => failed.checkNumber, 'check number', 1)
            .having((failed) => failed.input, 'input', 'Ala'),
      );
    });

    test('is checking and running until done, and can be stopped', () async {
      codeRunner.gate = Completer<void>();
      final viewModel = create('two');
      await viewModel.load();

      final checking = viewModel.check(code: 'package main', language: 'en');
      expect(viewModel.isChecking, isTrue);
      expect(viewModel.isRunning, isTrue);
      viewModel.stopRun();
      await checking;

      expect(viewModel.isChecking, isFalse);
      expect(
        viewModel.lastCheck,
        isA<CheckFailed>().having(
          (failed) => failed.run.status,
          'run status',
          RunStatus.stopped,
        ),
      );
    });

    test('keeps the error when the code cannot run', () async {
      codeRunner.result = const Result.error(GoNotInstalledException());
      final viewModel = create('two');
      await viewModel.load();

      await viewModel.check(code: 'package main', language: 'en');

      expect(viewModel.runError, isA<GoNotInstalledException>());
      expect(viewModel.lastCheck, isNull);
    });

    test('a run clears the check, and a check clears the run', () async {
      codeRunner.respond = greeter;
      final viewModel = create('two');
      await viewModel.load();

      await viewModel.check(code: 'package main', language: 'en');
      await viewModel.run(code: 'package main');
      expect(viewModel.lastCheck, isNull);
      expect(viewModel.lastRun, isNotNull);

      await viewModel.check(code: 'package main', language: 'en');
      expect(viewModel.lastRun, isNull);
      expect(viewModel.lastCheck, isNotNull);
    });
  });
}
