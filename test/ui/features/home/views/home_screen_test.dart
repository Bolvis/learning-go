import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/course_format_exception.dart';
import 'package:learning_go/l10n/generated/app_localizations.dart';
import 'package:learning_go/ui/features/home/view_models/home_view_model.dart';
import 'package:learning_go/ui/features/home/views/home_screen.dart';
import 'package:learning_go/utils/result.dart';

import '../../../../../testing/fakes/fake_course_repository.dart';
import '../../../../../testing/fixtures/course_fixtures.dart';
import '../../../../../testing/test_app.dart';

void main() {
  late FakeCourseRepository repository;

  Future<void> pumpHome(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
  }) async {
    final viewModel = HomeViewModel(courseRepository: repository);
    await viewModel.load();
    await tester.pumpWidget(
      testApp(HomeScreen(viewModel: viewModel), locale: locale),
    );
    await tester.pumpAndSettle();
  }

  setUp(() => repository = FakeCourseRepository());

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('greets the learner in ${locale.languageCode}', (tester) async {
      await pumpHome(tester, locale: locale);

      final strings = lookupAppLocalizations(locale);
      expect(find.text(strings.appTitle), findsOneWidget);
      expect(find.text(strings.homeTagline), findsOneWidget);
      expect(find.text(strings.emptyCoursesTitle), findsOneWidget);
      expect(find.text(strings.importCourse), findsOneWidget);
      expect(find.text(strings.addExampleCourse), findsOneWidget);
    });
  }

  testWidgets('falls back to English for an unsupported language', (
    tester,
  ) async {
    await pumpHome(tester, locale: const Locale('de'));

    final english = lookupAppLocalizations(const Locale('en'));
    expect(find.text(english.homeTagline), findsOneWidget);
  });

  testWidgets('lists imported courses', (tester) async {
    repository.courses.add(testCourse);

    await pumpHome(tester);

    expect(find.text(testCourse.title), findsOneWidget);
    expect(find.text('3 lessons  ·  by Tester'), findsOneWidget);
    expect(find.text('Import course'), findsOneWidget);
  });

  testWidgets('adds the example course', (tester) async {
    repository.exampleImportResult = const Result.ok(testCourse);
    await pumpHome(tester);

    await tester.tap(find.text('Add example course'));
    await tester.pumpAndSettle();

    expect(find.text(testCourse.title), findsOneWidget);
    expect(find.text('“Test course” is ready. Let’s go!'), findsOneWidget);
  });

  testWidgets('explains why a file could not be imported', (tester) async {
    repository.fileImportResult = const Result.error(
      CourseFormatException(
        CourseFormatProblem.missingField,
        lessonNumber: 2,
        field: 'task',
      ),
    );
    await pumpHome(tester, locale: const Locale('pl'));

    await tester.tap(find.text('Importuj kurs'));
    await tester.pumpAndSettle();

    expect(find.text('Nie można zaimportować tego kursu'), findsOneWidget);
    expect(find.text('Problem w lekcji 2:'), findsOneWidget);
    expect(find.text('Brakuje pola „task”.'), findsOneWidget);
  });

  testWidgets('asks before deleting a course', (tester) async {
    repository.courses.add(testCourse);
    await pumpHome(tester);

    await tester.tap(find.byTooltip('Course options'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete course'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();

    expect(repository.courses, isEmpty);
    expect(find.text('No courses yet'), findsOneWidget);
  });
}
