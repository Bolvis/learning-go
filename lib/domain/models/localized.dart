import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized.freezed.dart';

/// A course value in one or more languages (ADR-0020).
///
/// [values] maps language codes (`pl`, `en`…) to the value. The key
/// [neutral] holds a value written without a language, e.g. a plain
/// string in a single-language course file. Never empty.
@freezed
abstract class Localized<T> with _$Localized<T> {
  /// Creates a value from its translations.
  const factory Localized(Map<String, T> values) = _Localized<T>;

  const Localized._();

  /// Key of a value that is not tied to a language.
  static const String neutral = '';

  /// The value in [language], falling back to the neutral value, then
  /// English, then any translation.
  T resolve(String language) =>
      values[language] ??
      values[neutral] ??
      values['en'] ??
      values.values.first;

  /// Language codes this value is translated into (without [neutral]).
  Iterable<String> get languages =>
      values.keys.where((language) => language != neutral);
}
