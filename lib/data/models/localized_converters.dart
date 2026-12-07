import 'package:json_annotation/json_annotation.dart';

import '../../domain/models/localized.dart';
import 'multiline_text_converter.dart';

/// Reads a translatable text (ADR-0020): plain text (see
/// [MultilineTextConverter]) or `{"pl": text, "en": text}`.
///
/// Plain text is returned under the key [Localized.neutral].
class LocalizedTextConverter
    implements JsonConverter<Map<String, String>, Object> {
  /// Creates the converter.
  const LocalizedTextConverter();

  static const MultilineTextConverter _text = MultilineTextConverter();

  @override
  Map<String, String> fromJson(Object json) {
    if (json is Map<String, Object?>) {
      return {
        for (final MapEntry(:key, :value) in json.entries)
          key: _text.fromJson(_nonNull(value)),
      };
    }
    return {Localized.neutral: _text.fromJson(json)};
  }

  @override
  Object toJson(Map<String, String> value) => value;
}

/// Reads a translatable list of single-line texts (ADR-0020):
/// `["a", "b"]` or `{"pl": ["a"], "en": ["b"]}`.
///
/// A plain list is returned under the key [Localized.neutral].
class LocalizedLinesConverter
    implements JsonConverter<Map<String, List<String>>, Object> {
  /// Creates the converter.
  const LocalizedLinesConverter();

  @override
  Map<String, List<String>> fromJson(Object json) {
    if (json is Map<String, Object?>) {
      return {
        for (final MapEntry(:key, :value) in json.entries)
          key: _lines(_nonNull(value)),
      };
    }
    return {Localized.neutral: _lines(json)};
  }

  @override
  Object toJson(Map<String, List<String>> value) => value;

  static List<String> _lines(Object json) {
    if (json is! List<Object?>) {
      throw const FormatException('expected a list of texts');
    }
    return [
      for (final line in json)
        if (line is String)
          line
        else
          throw const FormatException('expected a list of texts'),
    ];
  }
}

Object _nonNull(Object? value) =>
    value ?? (throw const FormatException('a translation must not be null'));
