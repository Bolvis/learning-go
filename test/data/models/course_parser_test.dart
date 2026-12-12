import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/course_format_exception.dart';
import 'package:learning_go/data/models/course_parser.dart';
import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/domain/models/terminal_line.dart';
import 'package:learning_go/utils/result.dart';

import '../../../testing/fixtures/course_fixtures.dart';

void main() {
  const parser = CourseParser();

  Course parseOk(String json) => switch (parser.parse(json)) {
    Ok(:final value) => value,
    Err(:final error) => throw TestFailure('Expected Ok, got $error'),
  };

  CourseFormatException parseError(String json) => switch (parser.parse(json)) {
    Ok() => throw TestFailure('Expected an error'),
    Err(error: final CourseFormatException error) => error,
    Err(:final error) => throw TestFailure('Unexpected $error'),
  };

  group('valid course', () {
    test('maps metadata and joins line arrays', () {
      final course = parseOk(validCourseJson);

      expect(course.id, 'test-course');
      expect(course.description.resolve('en'), 'Line one\nLine two');
      expect(course.author, isEmpty);
      expect(course.languages, isEmpty);
      expect(course.lessons, hasLength(2));
      expect(course.lessons.first.task.resolve('en'), 'Do this.\nThen that.');
      expect(
        course.lessons.first.starterCode.resolve('en'),
        'package main\n\nfunc main() {\n\t// TODO\n}',
      );
    });

    test('marks lines starting with "> " as user input', () {
      final run = parseOk(validCourseJson).lessons.first.exampleRun
          .resolve('en');

      expect(run, const [
        TerminalLine(text: 'What is your name?', isInput: false),
        TerminalLine(text: 'Ala', isInput: true),
        TerminalLine(text: 'Hi Ala!', isInput: false),
      ]);
    });

    test('uses defaults for optional lesson fields', () {
      final lesson = parseOk(validCourseJson).lessons[1];

      expect(lesson.starterCode.resolve('en'), isEmpty);
      expect(lesson.hints.resolve('en'), isEmpty);
      expect(lesson.solution.resolve('en'), isEmpty);
      expect(lesson.exampleRun.resolve('en'), isEmpty);
      expect(lesson.checks, isEmpty);
    });

    test('reads checks, with optional input', () {
      final checks = parseOk(validCourseJson).lessons.first.checks;

      expect(checks, hasLength(2));
      expect(checks.first.input.resolve('en'), 'Ala');
      expect(
        checks.first.expectedOutput.resolve('en'),
        'What is your name?\nHi Ala!',
      );
      expect(checks.last.input.resolve('en'), isEmpty);
      expect(checks.last.expectedOutput.resolve('en'), 'Hi!');
    });
  });

  group('translated course', () {
    test('keeps every translation', () {
      final course = parseOk(multilingualCourseJson);
      final lesson = course.lessons.single;

      expect(course.languages, ['pl', 'en']);
      expect(course.title.resolve('pl'), 'Kurs');
      expect(course.title.resolve('en'), 'Course');
      expect(lesson.explanation.resolve('pl'), 'Wyjaśnienie.');
      expect(lesson.hints.resolve('en'), ['Hint', 'Second hint']);
      expect(
        lesson.exampleRun.resolve('pl').last,
        const TerminalLine(text: 'Ala', isInput: true),
      );
      // Plain values are shared by all languages.
      expect(lesson.starterCode.resolve('pl'), 'package main');
      expect(lesson.starterCode.resolve('en'), 'package main');
    });

    test('keeps translations of checks', () {
      final check = parseOk(multilingualCourseJson)
          .lessons
          .single
          .checks
          .single;

      expect(check.input.resolve('en'), 'Alice');
      expect(check.expectedOutput.resolve('pl'), 'Imię?\nCześć Ala!');
    });

    test('rejects a check with a missing translation', () {
      final error = parseError(
        multilingualCourseJson.replaceFirst(
          '"input": {"pl": "Ala", "en": "Alice"}',
          '"input": {"pl": "Ala"}',
        ),
      );

      expect(error.problem, CourseFormatProblem.missingTranslation);
      expect(error.field, 'input');
      expect(error.value, 'en');
      expect(error.lessonNumber, 1);
    });

    test('rejects a missing translation of a declared language', () {
      final error = parseError(
        multilingualCourseJson.replaceFirst(
          '"languages": ["pl", "en"]',
          '"languages": ["pl", "en", "ru"]',
        ),
      );

      expect(error.problem, CourseFormatProblem.missingTranslation);
      expect(error.field, 'title');
      expect(error.value, 'ru');
      expect(error.lessonNumber, isNull);
    });

    test('names the lesson with a missing translation', () {
      final error = parseError(
        multilingualCourseJson.replaceFirst(
          '"task": {"pl": "Zadanie.", "en": "Task."}',
          '"task": {"pl": "Zadanie."}',
        ),
      );

      expect(error.problem, CourseFormatProblem.missingTranslation);
      expect(error.field, 'task');
      expect(error.value, 'en');
      expect(error.lessonNumber, 1);
    });

    test('rejects an invalid language code', () {
      final error = parseError(
        multilingualCourseJson.replaceFirst('"en": "Course"', '"EN": "Course"'),
      );

      expect(error.problem, CourseFormatProblem.invalidLanguageCode);
      expect(error.value, 'EN');
    });

    test('rejects an invalid entry in languages', () {
      final error = parseError(
        multilingualCourseJson.replaceFirst(
          '["pl", "en"]',
          '["pl", "english"]',
        ),
      );

      expect(error.problem, CourseFormatProblem.invalidLanguageCode);
      expect(error.field, 'languages');
    });

    test('rejects a title that is empty in one language', () {
      final error = parseError(
        multilingualCourseJson.replaceFirst('"en": "Hello"', '"en": " "'),
      );

      expect(error.problem, CourseFormatProblem.emptyTitle);
      expect(error.lessonNumber, 1);
    });
  });

  group('invalid course', () {
    String withChange(String from, String to) {
      expect(validCourseJson, contains(from));
      return validCourseJson.replaceFirst(from, to);
    }

    test('rejects text that is not JSON', () {
      expect(parseError('{ nope').problem, CourseFormatProblem.invalidJson);
    });

    test('rejects JSON that is not an object', () {
      expect(parseError('[1, 2]').problem, CourseFormatProblem.notAnObject);
    });

    test('rejects an unknown schemaVersion', () {
      final error = parseError(
        withChange('"schemaVersion": 1', '"schemaVersion": 2'),
      );

      expect(error.problem, CourseFormatProblem.unsupportedSchemaVersion);
      expect(error.value, '2');
    });

    test('names a missing course field', () {
      final error = parseError(withChange('"title": "Test course",', ''));

      expect(error.problem, CourseFormatProblem.missingField);
      expect(error.field, 'title');
      expect(error.lessonNumber, isNull);
    });

    test('names the lesson with a missing field', () {
      final error = parseError(withChange('"task": "Do more."', '"x": 1'));

      expect(error.problem, CourseFormatProblem.missingField);
      expect(error.field, 'task');
      expect(error.lessonNumber, 2);
    });

    test('names the lesson with a check without expected output', () {
      final error = parseError(
        withChange('{"expectedOutput": "Hi!"}', '{"input": "Hi"}'),
      );

      expect(error.problem, CourseFormatProblem.missingField);
      expect(error.field, 'expectedOutput');
      expect(error.lessonNumber, 1);
    });

    test('reports checks that are not a list', () {
      final error = parseError(
        withChange('"task": "Do more."', '"task": "Do more.", "checks": "x"'),
      );

      expect(error.problem, CourseFormatProblem.wrongType);
      expect(error.field, 'checks');
      expect(error.lessonNumber, 2);
    });

    test('reports a field with the wrong type', () {
      final error = parseError(
        withChange('"title": "First lesson"', '"title": 42'),
      );

      expect(error.problem, CourseFormatProblem.wrongType);
      expect(error.field, 'title');
      expect(error.lessonNumber, 1);
    });

    test('reports a null field', () {
      final error = parseError(
        withChange(
          '"programmingLanguage": "go"',
          '"programmingLanguage": null',
        ),
      );

      expect(error.problem, CourseFormatProblem.nullField);
      expect(error.field, 'programmingLanguage');
    });

    test('rejects ids with invalid characters', () {
      final error = parseError(
        withChange('"id": "test-course"', '"id": "Test Course"'),
      );

      expect(error.problem, CourseFormatProblem.invalidId);
      expect(error.value, 'Test Course');
    });

    test('rejects duplicate lesson ids', () {
      final error = parseError(withChange('"id": "second"', '"id": "first"'));

      expect(error.problem, CourseFormatProblem.duplicateLessonId);
      expect(error.lessonNumber, 2);
    });

    test('rejects an empty lesson list', () {
      final json = validCourseJson.replaceFirst(
        RegExp(r'"lessons": \[.*\]', dotAll: true),
        '"lessons": []',
      );

      expect(parseError(json).problem, CourseFormatProblem.noLessons);
    });

    test('rejects an empty title', () {
      final error = parseError(
        withChange('"title": "Test course"', '"title": "  "'),
      );

      expect(error.problem, CourseFormatProblem.emptyTitle);
    });
  });
}
