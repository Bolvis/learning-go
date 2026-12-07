import 'package:json_annotation/json_annotation.dart';

import 'lesson_file_model.dart';
import 'multiline_text_converter.dart';

part 'course_file_model.g.dart';

/// A course exactly as written in a course file. The format is documented
/// in `docs/courses/README.md`.
@JsonSerializable(checked: true, createToJson: false)
class CourseFileModel {
  /// Creates a course file model.
  const CourseFileModel({
    required this.schemaVersion,
    required this.id,
    required this.title,
    required this.description,
    required this.programmingLanguage,
    required this.author,
    required this.lessons,
  });

  /// Parses decoded JSON. Throws `CheckedFromJsonException` when invalid.
  factory CourseFileModel.fromJson(Map<String, dynamic> json) =>
      _$CourseFileModelFromJson(json);

  /// Version of the file format.
  @JsonKey(required: true, disallowNullValue: true)
  final int schemaVersion;

  /// Identifier; importing a course with the same id replaces it.
  @JsonKey(required: true, disallowNullValue: true)
  final String id;

  /// Course title.
  @JsonKey(required: true, disallowNullValue: true)
  final String title;

  /// Short description.
  @JsonKey(defaultValue: '')
  @MultilineTextConverter()
  final String description;

  /// Programming language taught, e.g. `go`.
  @JsonKey(required: true, disallowNullValue: true)
  final String programmingLanguage;

  /// Author name.
  @JsonKey(defaultValue: '')
  final String author;

  /// Lessons in order.
  @JsonKey(required: true, disallowNullValue: true)
  final List<LessonFileModel> lessons;
}
