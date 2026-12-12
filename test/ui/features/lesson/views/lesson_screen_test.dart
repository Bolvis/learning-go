import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/go_not_installed_exception.dart';
import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/domain/models/program_run.dart';
import 'package:learning_go/domain/models/run_status.dart';
import 'package:learning_go/domain/use_cases/check_solution_use_case.dart';
import 'package:learning_go/ui/core/widgets/confetti_burst.dart';
import 'package:learning_go/ui/features/lesson/view_models/lesson_view_model.dart';
import 'package:learning_go/ui/features/lesson/views/lesson_screen.dart';
import 'package:learning_go/utils/result.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../testing/fakes/fake_code_runner_repository.dart';
import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';
import '../../../../../testing/test_app.dart';

void main() {
  Future<LessonViewModel> pumpLesson(
    WidgetTester tester,
    String lessonId, {
    Course course = testCourse,
    Locale locale = const Locale('en'),
    FakeCodeRunnerRepository? codeRunner,
  }) async {
    final runner = codeRunner ?? FakeCodeRunnerRepository();
    final viewModel = LessonViewModel(
      courseRepository: FakeCourseRepository(courses: [course]),
      codeRunnerRepository: runner,
      checkSolutionUseCase: CheckSolutionUseCase(codeRunnerRepository: runner),
      courseId: course.id,
      lessonId: lessonId,
    );
    await viewModel.load();
    // A tall window so the whole lesson is built.
    tester.view.physicalSize = const Size(1200, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      testApp(LessonScreen(viewModel: viewModel), locale: locale),
    );
    return viewModel;
  }

  testWidgets('shows the lesson sections', (tester) async {
    await pumpLesson(tester, 'two');

    expect(find.text('Lesson two'), findsOneWidget);
    expect(find.text('Lesson 2 of 3'), findsOneWidget);
    expect(find.text('Second explanation.'), findsOneWidget);
    expect(find.text('Second task.'), findsOneWidget);
    expect(find.text('package main'), findsOneWidget);
    expect(find.text('› Ala'), findsOneWidget);
    expect(find.text('Previous lesson'), findsOneWidget);
    expect(find.text('Next lesson'), findsOneWidget);
  });

  testWidgets('reveals hints one by one', (tester) async {
    await pumpLesson(tester, 'two');
    expect(find.text('Hint one'), findsNothing);

    await tester.tap(find.text('Show a hint'));
    await tester.pump();
    expect(find.text('Hint one'), findsOneWidget);
    expect(find.text('Hint two'), findsNothing);

    await tester.tap(find.text('Show a hint'));
    await tester.pump();
    expect(find.text('Hint two'), findsOneWidget);
    expect(find.text('Show a hint'), findsNothing);
  });

  testWidgets('shows and hides the solution', (tester) async {
    await pumpLesson(tester, 'two');
    expect(find.text('func main() {}'), findsNothing);

    await tester.tap(find.text('Show solution'));
    await tester.pump();
    expect(find.text('func main() {}'), findsOneWidget);

    await tester.tap(find.text('Hide solution'));
    await tester.pump();
    expect(find.text('func main() {}'), findsNothing);
  });

  testWidgets('hides empty sections and navigation at the edges', (
    tester,
  ) async {
    await pumpLesson(tester, 'one');

    expect(find.text('Starter code'), findsNothing);
    expect(find.text('Hints'), findsNothing);
    expect(find.text('Previous lesson'), findsNothing);
    expect(find.text('Next lesson'), findsOneWidget);
  });

  testWidgets('explains when the lesson does not exist', (tester) async {
    await pumpLesson(tester, 'missing');

    expect(find.text('This lesson could not be found.'), findsOneWidget);
  });

  group('one language per screen (ADR-0020)', () {
    testWidgets('shows content and labels in the app language', (tester) async {
      await pumpLesson(
        tester,
        'only',
        course: polishRussianCourse,
        locale: const Locale('ru'),
      );
      await tester.tap(find.text('Показать подсказку'));
      await tester.pump();

      expect(find.text('Урок'), findsOneWidget);
      expect(find.text('Твоё задание'), findsOneWidget);
      expect(find.text('Задание'), findsOneWidget);
      expect(find.text('Подсказка'), findsOneWidget);
      expect(find.text('Zadanie'), findsNothing);
    });

    testWidgets('switches labels to the course language when the course '
        'lacks the app language', (tester) async {
      await pumpLesson(tester, 'only', course: polishRussianCourse);

      expect(find.text('Zadanie'), findsOneWidget);
      expect(find.text('Twoje zadanie'), findsOneWidget);
      expect(find.text('Your task'), findsNothing);
      expect(find.text('Lekcja 1 z 1'), findsOneWidget);
    });
  });

  group('running code (ADR-0014)', () {
    testWidgets('starts the editor with the starter code', (tester) async {
      await pumpLesson(tester, 'two');

      expect(find.text('Your code'), findsOneWidget);
      expect(find.text('Starter code'), findsNothing);
      expect(find.widgetWithText(TextField, 'package main'), findsOneWidget);
      expect(find.text('Run'), findsOneWidget);
    });

    testWidgets('asks for input only when the example run has some', (
      tester,
    ) async {
      await pumpLesson(tester, 'two');
      expect(
        find.text('What you type into the program, one answer per line'),
        findsOneWidget,
      );

      await pumpLesson(tester, 'one');
      expect(
        find.text('What you type into the program, one answer per line'),
        findsNothing,
      );
    });

    testWidgets('runs the edited code and shows the output', (tester) async {
      final codeRunner = FakeCodeRunnerRepository();
      await pumpLesson(tester, 'two', codeRunner: codeRunner);

      await tester.enterText(
        find.widgetWithText(TextField, 'package main'),
        'package main // edited',
      );
      await tester.enterText(
        find.widgetWithText(
          TextField,
          'What you type into the program, one answer per line',
        ),
        'Ala',
      );
      await tester.tap(find.text('Run'));
      await tester.pumpAndSettle();

      expect(codeRunner.lastRequest, (
        code: 'package main // edited',
        input: 'Ala',
      ));
      expect(find.text('Done! Your program ran.'), findsOneWidget);
      expect(find.textContaining('Hello', findRichText: true), findsWidgets);
    });

    testWidgets('explains compile errors', (tester) async {
      final codeRunner = FakeCodeRunnerRepository()
        ..result = const Result.ok(
          ProgramRun(
            status: RunStatus.compileError,
            errors: './main.go:1:1: expected package',
          ),
        );
      await pumpLesson(tester, 'two', codeRunner: codeRunner);

      await tester.tap(find.text('Run'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Your code has a mistake'), findsOneWidget);
      expect(
        find.textContaining('expected package', findRichText: true),
        findsWidgets,
      );
    });

    testWidgets('tells how to install Go when it is missing', (tester) async {
      final codeRunner = FakeCodeRunnerRepository()
        ..result = const Result.error(GoNotInstalledException());
      await pumpLesson(tester, 'two', codeRunner: codeRunner);

      await tester.tap(find.text('Run'));
      await tester.pumpAndSettle();

      expect(find.textContaining('go.dev/dl'), findsOneWidget);
    });

    testWidgets('resets the editor to the starter code', (tester) async {
      await pumpLesson(tester, 'two');
      await tester.enterText(
        find.widgetWithText(TextField, 'package main'),
        'oops',
      );

      await tester.tap(find.text('Start over'));
      await tester.pump();

      expect(find.widgetWithText(TextField, 'package main'), findsOneWidget);
    });

    testWidgets('shows read-only starter code where code cannot run', (
      tester,
    ) async {
      await pumpLesson(
        tester,
        'two',
        codeRunner: FakeCodeRunnerRepository(isSupported: false),
      );

      expect(find.text('Starter code'), findsOneWidget);
      expect(find.text('Run'), findsNothing);
      expect(find.textContaining('desktop app'), findsOneWidget);
    });

    testWidgets('numbers the lines of the code', (tester) async {
      await pumpLesson(tester, 'two');
      expect(find.text('1'), findsOneWidget);
      expect(find.text('1\n2\n3'), findsNothing);

      await tester.enterText(
        find.widgetWithText(TextField, 'package main'),
        'package main\n\nfunc main() {}',
      );
      await tester.pump();

      expect(find.text('1\n2\n3'), findsOneWidget);
    });

    testWidgets('highlights the code', (tester) async {
      await pumpLesson(tester, 'two');

      final field = tester.widget<EditableText>(
        find.descendant(
          of: find.widgetWithText(TextField, 'package main'),
          matching: find.byType(EditableText),
        ),
      );
      final span = field.controller.buildTextSpan(
        context: tester.element(find.byWidget(field)),
        withComposing: false,
      );

      expect(span.children, isNotEmpty);
      expect(span.toPlainText(), 'package main');
    });
  });

  group('checking code', () {
    testWidgets('offers Check only for lessons with checks', (tester) async {
      await pumpLesson(tester, 'one');
      expect(find.text('Check'), findsNothing);

      await pumpLesson(tester, 'two');
      expect(find.text('Check'), findsOneWidget);
    });

    testWidgets('praises a program that prints the expected output', (
      tester,
    ) async {
      final codeRunner = FakeCodeRunnerRepository()
        ..respond = (input) => Result.ok(
          ProgramRun(
            status: RunStatus.finished,
            output: 'Name?\nHi $input!\n',
            exitCode: 0,
          ),
        );
      await pumpLesson(tester, 'two', codeRunner: codeRunner);

      await tester.tap(find.text('Check'));
      await tester.pump(const Duration(milliseconds: 100));

      expect(
        find.text('Well done! Your program passed all the checks: 2 of 2.'),
        findsOneWidget,
      );
      expect(find.byKey(ConfettiBurst.confettiKey), findsOneWidget);

      await tester.pumpAndSettle();
      expect(find.byKey(ConfettiBurst.confettiKey), findsNothing);
    });

    testWidgets('shows the input, expected and actual output on failure', (
      tester,
    ) async {
      final codeRunner = FakeCodeRunnerRepository()
        ..result = const Result.ok(
          ProgramRun(
            status: RunStatus.finished,
            output: 'Hello\n',
            exitCode: 0,
          ),
        );
      await pumpLesson(tester, 'two', codeRunner: codeRunner);

      await tester.tap(find.text('Check'));
      await tester.pumpAndSettle();

      expect(
        find.text("Not quite yet: check 1 of 2 didn't pass."),
        findsOneWidget,
      );
      expect(find.byKey(ConfettiBurst.confettiKey), findsNothing);
      expect(find.text('Typed into your program'), findsOneWidget);
      expect(find.text('Your program should print'), findsOneWidget);
      expect(find.text('Your program printed'), findsOneWidget);
      expect(
        find.textContaining('Hi Ala!', findRichText: true),
        findsOneWidget,
      );
    });

    testWidgets('explains compile errors instead of comparing output', (
      tester,
    ) async {
      final codeRunner = FakeCodeRunnerRepository()
        ..result = const Result.ok(
          ProgramRun(status: RunStatus.compileError, errors: 'oops'),
        );
      await pumpLesson(tester, 'two', codeRunner: codeRunner);

      await tester.tap(find.text('Check'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Your code has a mistake'), findsOneWidget);
      expect(find.text('Your program should print'), findsNothing);
    });

    testWidgets('shows progress and Stop while checking', (tester) async {
      final codeRunner = FakeCodeRunnerRepository()..gate = Completer<void>();
      await pumpLesson(tester, 'two', codeRunner: codeRunner);

      await tester.tap(find.text('Check'));
      await tester.pump();

      expect(find.text('Checking your program…'), findsOneWidget);
      await tester.tap(find.text('Stop'));
      await tester.pumpAndSettle();
      expect(find.text('You stopped the program.'), findsOneWidget);
    });

    testWidgets('checks in Polish', (tester) async {
      final codeRunner = FakeCodeRunnerRepository()
        ..respond = (input) => Result.ok(
          ProgramRun(
            status: RunStatus.finished,
            output: 'Name?\nHi $input!\n',
            exitCode: 0,
          ),
        );
      await pumpLesson(
        tester,
        'two',
        codeRunner: codeRunner,
        locale: const Locale('pl'),
      );

      await tester.tap(find.text('Sprawdź'));
      await tester.pumpAndSettle();

      expect(
        find.text('Brawo! Twój program przeszedł wszystkie testy: 2 z 2.'),
        findsOneWidget,
      );
    });
  });
}
