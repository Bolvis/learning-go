import 'package:json_annotation/json_annotation.dart';

import 'check_file_model.dart';
import 'localized_converters.dart';

part 'lesson_file_model.g.dart';

/// A lesson exactly as written in a course file (schema version 1).
///
/// Translatable fields map language codes to values; a plain value is
/// stored under `Localized.neutral` (ADR-0020).
@JsonSerializable(checked: true, createToJson: false)
class LessonFileModel {
  /// Creates a lesson file model.
  const LessonFileModel({
    required this.id,
    required this.title,
    required this.explanation,
    required this.task,
    required this.starterCode,
    required this.hints,
    required this.solution,
    required this.exampleRun,
    required this.checks,
  });

  /// Parses decoded JSON. Throws `CheckedFromJsonException` when invalid.
  factory LessonFileModel.fromJson(Map<String, dynamic> json) =>
      _$LessonFileModelFromJson(json);

  /// Identifier, unique within the course.
  @JsonKey(required: true, disallowNullValue: true)
  final String id;

  /// Lesson title.
  @JsonKey(required: true, disallowNullValue: true)
  @LocalizedTextConverter()
  final Map<String, String> title;

  /// What the learner needs to know.
  @JsonKey(required: true, disallowNullValue: true)
  @LocalizedTextConverter()
  final Map<String, String> explanation;

  /// What the learner should do.
  @JsonKey(required: true, disallowNullValue: true)
  @LocalizedTextConverter()
  final Map<String, String> task;

  /// Code to start from.
  @JsonKey(defaultValue: <String, String>{})
  @LocalizedTextConverter()
  final Map<String, String> starterCode;

  /// Hints, revealed one by one.
  @JsonKey(defaultValue: <String, List<String>>{})
  @LocalizedLinesConverter()
  final Map<String, List<String>> hints;

  /// Example solution.
  @JsonKey(defaultValue: <String, String>{})
  @LocalizedTextConverter()
  final Map<String, String> solution;

  /// Terminal transcript; lines starting with `> ` are user input.
  @JsonKey(defaultValue: <String, List<String>>{})
  @LocalizedLinesConverter()
  final Map<String, List<String>> exampleRun;

  /// Cases the learner's program is checked against (ADR-0021).
  @JsonKey(defaultValue: <CheckFileModel>[])
  final List<CheckFileModel> checks;
}
