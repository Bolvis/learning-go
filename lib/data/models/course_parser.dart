import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import '../../domain/models/course.dart';
import '../../domain/models/lesson.dart';
import '../../domain/models/localized.dart';
import '../../domain/models/output_check.dart';
import '../../domain/models/terminal_line.dart';
import '../../utils/result.dart';
import 'course_file_model.dart';
import 'course_format_exception.dart';
import 'lesson_file_model.dart';

/// Turns the text of a course file into a validated [Course] (ADR-0016).
class CourseParser {
  /// Creates the parser.
  const CourseParser();

  /// The only file format version this app understands.
  static const int supportedSchemaVersion = 1;

  /// Prefix marking user input in `exampleRun` lines.
  static const String inputPrefix = '> ';

  static final RegExp _idPattern = RegExp(r'^[a-z0-9][a-z0-9-]*$');

  /// Two or three lowercase letters, like `pl`, `en` or `ru`.
  static final RegExp _languagePattern = RegExp(r'^[a-z]{2,3}$');

  /// Parses and validates [source]. Never throws: problems are returned
  /// as a [CourseFormatException].
  Result<Course> parse(String source) {
    final Object? decoded;
    try {
      decoded = jsonDecode(source);
    } on FormatException {
      return const Result.error(
        CourseFormatException(CourseFormatProblem.invalidJson),
      );
    }

    if (decoded is! Map<String, dynamic>) {
      return const Result.error(
        CourseFormatException(CourseFormatProblem.notAnObject),
      );
    }

    final version = decoded['schemaVersion'];
    if (version is int && version != supportedSchemaVersion) {
      return Result.error(
        CourseFormatException(
          CourseFormatProblem.unsupportedSchemaVersion,
          field: 'schemaVersion',
          value: '$version',
        ),
      );
    }

    // Lessons are checked one by one first, so errors can name the lesson.
    final lessons = decoded['lessons'];
    if (lessons is List<Object?>) {
      for (final (index, lesson) in lessons.indexed) {
        final lessonNumber = index + 1;
        if (lesson is! Map<String, dynamic>) {
          return Result.error(
            CourseFormatException(
              CourseFormatProblem.wrongType,
              lessonNumber: lessonNumber,
              field: 'lessons',
            ),
          );
        }
        try {
          LessonFileModel.fromJson(lesson);
        } on CheckedFromJsonException catch (error) {
          return Result.error(_describe(error, lessonNumber: lessonNumber));
        }
      }
    }

    final CourseFileModel model;
    try {
      model = CourseFileModel.fromJson(decoded);
    } on CheckedFromJsonException catch (error) {
      return Result.error(_describe(error));
    }

    return _validate(model);
  }

  Result<Course> _validate(CourseFileModel model) {
    if (!_idPattern.hasMatch(model.id)) {
      return Result.error(
        CourseFormatException(
          CourseFormatProblem.invalidId,
          field: 'id',
          value: model.id,
        ),
      );
    }
    for (final language in model.languages) {
      if (!_languagePattern.hasMatch(language)) {
        return Result.error(
          CourseFormatException(
            CourseFormatProblem.invalidLanguageCode,
            field: 'languages',
            value: language,
          ),
        );
      }
    }

    final courseProblem = _checkTranslations(model.languages, {
      'title': model.title,
      'description': model.description,
    });
    if (courseProblem != null) {
      return Result.error(courseProblem);
    }
    if (_hasEmptyText(model.title)) {
      return const Result.error(
        CourseFormatException(CourseFormatProblem.emptyTitle, field: 'title'),
      );
    }
    if (model.lessons.isEmpty) {
      return const Result.error(
        CourseFormatException(CourseFormatProblem.noLessons, field: 'lessons'),
      );
    }

    final seenIds = <String>{};
    for (final (index, lesson) in model.lessons.indexed) {
      final lessonNumber = index + 1;
      if (!_idPattern.hasMatch(lesson.id)) {
        return Result.error(
          CourseFormatException(
            CourseFormatProblem.invalidId,
            lessonNumber: lessonNumber,
            field: 'id',
            value: lesson.id,
          ),
        );
      }
      if (!seenIds.add(lesson.id)) {
        return Result.error(
          CourseFormatException(
            CourseFormatProblem.duplicateLessonId,
            lessonNumber: lessonNumber,
            field: 'id',
            value: lesson.id,
          ),
        );
      }
      final lessonProblem = _checkTranslations(model.languages, {
        'title': lesson.title,
        'explanation': lesson.explanation,
        'task': lesson.task,
        'starterCode': lesson.starterCode,
        'hints': lesson.hints,
        'solution': lesson.solution,
        'exampleRun': lesson.exampleRun,
      }, lessonNumber: lessonNumber);
      if (lessonProblem != null) {
        return Result.error(lessonProblem);
      }
      for (final check in lesson.checks) {
        final checkProblem = _checkTranslations(model.languages, {
          'input': check.input,
          'expectedOutput': check.expectedOutput,
        }, lessonNumber: lessonNumber);
        if (checkProblem != null) {
          return Result.error(checkProblem);
        }
      }
      if (_hasEmptyText(lesson.title)) {
        return Result.error(
          CourseFormatException(
            CourseFormatProblem.emptyTitle,
            lessonNumber: lessonNumber,
            field: 'title',
          ),
        );
      }
    }

    return Result.ok(_toDomain(model));
  }

  /// Checks the language codes of translated [fields] and, when the course
  /// declares [languages], that every translated field has all of them.
  CourseFormatException? _checkTranslations(
    List<String> languages,
    Map<String, Map<String, Object>> fields, {
    int? lessonNumber,
  }) {
    for (final MapEntry(key: field, value: translations) in fields.entries) {
      final translated = translations.keys.where(
        (language) => language != Localized.neutral,
      );
      for (final language in translated) {
        if (!_languagePattern.hasMatch(language)) {
          return CourseFormatException(
            CourseFormatProblem.invalidLanguageCode,
            lessonNumber: lessonNumber,
            field: field,
            value: language,
          );
        }
      }
      if (translated.isEmpty) {
        continue;
      }
      for (final language in languages) {
        if (!translations.containsKey(language)) {
          return CourseFormatException(
            CourseFormatProblem.missingTranslation,
            lessonNumber: lessonNumber,
            field: field,
            value: language,
          );
        }
      }
    }
    return null;
  }

  static bool _hasEmptyText(Map<String, String> translations) =>
      translations.values.any((text) => text.trim().isEmpty);

  Course _toDomain(CourseFileModel model) => Course(
    id: model.id,
    title: _text(model.title, trim: true),
    description: _text(model.description, trim: true),
    programmingLanguage: model.programmingLanguage,
    author: model.author.trim(),
    languages: model.languages,
    lessons: [for (final lesson in model.lessons) _lessonToDomain(lesson)],
  );

  Lesson _lessonToDomain(LessonFileModel model) => Lesson(
    id: model.id,
    title: _text(model.title, trim: true),
    explanation: _text(model.explanation, trim: true),
    task: _text(model.task, trim: true),
    starterCode: _text(model.starterCode),
    hints: _localized(model.hints, const []),
    solution: _text(model.solution),
    exampleRun: _localized({
      for (final MapEntry(key: language, value: lines)
          in model.exampleRun.entries)
        language: [for (final line in lines) _terminalLine(line)],
    }, const []),
    checks: [
      for (final check in model.checks)
        OutputCheck(
          input: _text(check.input),
          expectedOutput: _text(check.expectedOutput),
        ),
    ],
  );

  static TerminalLine _terminalLine(String line) => line.startsWith(inputPrefix)
      ? TerminalLine(text: line.substring(inputPrefix.length), isInput: true)
      : TerminalLine(text: line, isInput: false);

  static Localized<String> _text(
    Map<String, String> translations, {
    bool trim = false,
  }) => _localized({
    for (final MapEntry(key: language, value: text) in translations.entries)
      language: trim ? text.trim() : text,
  }, '');

  /// Absent optional fields become one neutral [empty] value, so a
  /// [Localized] is never empty.
  static Localized<T> _localized<T>(Map<String, T> translations, T empty) =>
      Localized(
        translations.isEmpty ? {Localized.neutral: empty} : translations,
      );

  /// Converts a json_serializable error into a [CourseFormatException]
  /// naming the offending field.
  CourseFormatException _describe(
    CheckedFromJsonException error, {
    int? lessonNumber,
  }) {
    final innerError = error.innerError;
    if (innerError is MissingRequiredKeysException) {
      return CourseFormatException(
        CourseFormatProblem.missingField,
        lessonNumber: lessonNumber,
        field: innerError.missingKeys.join(', '),
      );
    }
    if (innerError is DisallowedNullValueException) {
      return CourseFormatException(
        CourseFormatProblem.nullField,
        lessonNumber: lessonNumber,
        field: innerError.keysWithNullValues.join(', '),
      );
    }
    return CourseFormatException(
      CourseFormatProblem.wrongType,
      lessonNumber: lessonNumber,
      field: error.key,
    );
  }
}
