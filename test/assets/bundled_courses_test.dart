import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/course_parser.dart';
import 'package:learning_go/data/repositories/code_runner_repository_local.dart';
import 'package:learning_go/data/services/course_asset_service.dart';
import 'package:learning_go/data/services/go_toolchain_service.dart';
import 'package:learning_go/domain/models/check_result.dart';
import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/domain/use_cases/check_solution_use_case.dart';
import 'package:learning_go/utils/result.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<Course> loadExampleCourse() async {
    final json = await rootBundle.loadString(
      CourseAssetService.exampleCoursePath,
    );
    return switch (const CourseParser().parse(json)) {
      Ok(:final value) => value,
      Err(:final error) => throw TestFailure(
        'The example course is invalid: $error',
      ),
    };
  }

  test('the bundled example course is a valid course', () async {
    final course = await loadExampleCourse();

    expect(course.lessons, hasLength(4));
    // The parser has checked every field has all of these (ADR-0020).
    expect(course.languages, ['pl', 'en', 'ru']);
  });

  test('every lesson of the example course can be checked', () async {
    final course = await loadExampleCourse();

    for (final lesson in course.lessons) {
      expect(lesson.checks, isNotEmpty, reason: lesson.id);
    }
  });

  final hasGo =
      Process.runSync('go', ['version'], runInShell: true).exitCode == 0;

  test(
    'every example solution passes its checks, in every language',
    () async {
      final course = await loadExampleCourse();
      const checkSolution = CheckSolutionUseCase(
        codeRunnerRepository: CodeRunnerRepositoryLocal(
          goToolchainService: GoToolchainService(),
        ),
      );

      for (final lesson in course.lessons) {
        for (final language in course.languages) {
          final result = await checkSolution(
            programmingLanguage: course.programmingLanguage,
            code: lesson.solution.resolve(language),
            checks: [
              for (final check in lesson.checks)
                (
                  input: check.input.resolve(language),
                  expectedOutput: check.expectedOutput.resolve(language),
                ),
            ],
          );

          expect(
            result,
            isA<Ok<CheckResult>>().having(
              (ok) => ok.value,
              'check result',
              isA<CheckPassed>(),
            ),
            reason: '${lesson.id} ($language)',
          );
        }
      }
    },
    skip: hasGo ? false : 'Go is not installed',
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
