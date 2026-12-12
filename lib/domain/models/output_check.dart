import 'package:freezed_annotation/freezed_annotation.dart';

import 'localized.dart';

part 'output_check.freezed.dart';

/// A case the learner's program is checked against: typed [input] and
/// the output a correct program prints (ADR-0021).
@freezed
abstract class OutputCheck with _$OutputCheck {
  /// Creates a check.
  const factory OutputCheck({
    /// What is typed into the program, one line per line. Empty when
    /// nothing is.
    required Localized<String> input,

    /// What a correct program prints.
    required Localized<String> expectedOutput,
  }) = _OutputCheck;
}
