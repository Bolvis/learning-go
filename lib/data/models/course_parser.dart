import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

import '../../domain/models/course.dart';
import '../../domain/models/lesson.dart';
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
    if (model.title.trim().isEmpty) {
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
      if (lesson.title.trim().isEmpty) {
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

  Course _toDomain(CourseFileModel model) => Course(
    id: model.id,
    title: model.title.trim(),
    description: model.description.trim(),
    programmingLanguage: model.programmingLanguage,
    author: model.author.trim(),
    lessons: [for (final lesson in model.lessons) _lessonToDomain(lesson)],
  );

  Lesson _lessonToDomain(LessonFileModel model) => Lesson(
    id: model.id,
    title: model.title.trim(),
    explanation: model.explanation.trim(),
    task: model.task.trim(),
    starterCode: model.starterCode,
    hints: model.hints,
    solution: model.solution,
    exampleRun: [
      for (final line in model.exampleRun)
        if (line.startsWith(inputPrefix))
          TerminalLine(text: line.substring(inputPrefix.length), isInput: true)
        else
          TerminalLine(text: line, isInput: false),
    ],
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
