import 'package:json_annotation/json_annotation.dart';

import 'localized_converters.dart';

part 'check_file_model.g.dart';

/// One output check of a lesson exactly as written in a course file
/// (ADR-0021). Both fields are translatable texts (ADR-0020).
@JsonSerializable(checked: true, createToJson: false)
class CheckFileModel {
  /// Creates a check file model.
  const CheckFileModel({required this.input, required this.expectedOutput});

  /// Parses decoded JSON. Throws `CheckedFromJsonException` when invalid.
  factory CheckFileModel.fromJson(Map<String, dynamic> json) =>
      _$CheckFileModelFromJson(json);

  /// What is typed into the program. Empty when nothing is.
  @JsonKey(defaultValue: <String, String>{})
  @LocalizedTextConverter()
  final Map<String, String> input;

  /// What the program must print.
  @JsonKey(required: true, disallowNullValue: true)
  @LocalizedTextConverter()
  final Map<String, String> expectedOutput;
}
