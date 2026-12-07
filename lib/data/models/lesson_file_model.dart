import 'package:json_annotation/json_annotation.dart';

import 'multiline_text_converter.dart';

part 'lesson_file_model.g.dart';

/// A lesson exactly as written in a course file (schema version 1).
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
  });

  /// Parses decoded JSON. Throws `CheckedFromJsonException` when invalid.
  factory LessonFileModel.fromJson(Map<String, dynamic> json) =>
      _$LessonFileModelFromJson(json);

  /// Identifier, unique within the course.
  @JsonKey(required: true, disallowNullValue: true)
  final String id;

  /// Lesson title.
  @JsonKey(required: true, disallowNullValue: true)
  final String title;

  /// What the learner needs to know.
  @JsonKey(required: true, disallowNullValue: true)
  @MultilineTextConverter()
  final String explanation;

  /// What the learner should do.
  @JsonKey(required: true, disallowNullValue: true)
  @MultilineTextConverter()
  final String task;

  /// Code to start from.
  @JsonKey(defaultValue: '')
  @MultilineTextConverter()
  final String starterCode;

  /// Hints, revealed one by one.
  @JsonKey(defaultValue: <String>[])
  final List<String> hints;

  /// Example solution.
  @JsonKey(defaultValue: '')
  @MultilineTextConverter()
  final String solution;

  /// Terminal transcript; lines starting with `> ` are user input.
  @JsonKey(defaultValue: <String>[])
  final List<String> exampleRun;
}
