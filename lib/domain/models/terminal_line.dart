import 'package:freezed_annotation/freezed_annotation.dart';

part 'terminal_line.freezed.dart';

/// One line of a terminal session: printed by the program, or typed by
/// the user.
@freezed
abstract class TerminalLine with _$TerminalLine {
  /// Creates a terminal line.
  const factory TerminalLine({required String text, required bool isInput}) =
      _TerminalLine;
}
