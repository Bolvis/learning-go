import 'package:json_annotation/json_annotation.dart';

/// Reads text written either as one string or as an array of lines
/// (joined with `\n`). Arrays make code readable in hand-written JSON.
class MultilineTextConverter implements JsonConverter<String, Object> {
  /// Creates the converter.
  const MultilineTextConverter();

  @override
  String fromJson(Object json) {
    if (json is String) {
      return json;
    }
    if (json is List<Object?>) {
      final lines = <String>[];
      for (final line in json) {
        if (line is! String) {
          throw const FormatException('expected text or a list of text lines');
        }
        lines.add(line);
      }
      return lines.join('\n');
    }
    throw const FormatException('expected text or a list of text lines');
  }

  @override
  Object toJson(String text) => text;
}
