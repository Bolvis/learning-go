import 'package:material_ui/material_ui.dart';

/// The playful brand palette. Widgets must not use raw `Color(0x...)`
/// literals: take colors from [Theme.of] or from this class.
abstract final class AppColors {
  /// Warm yellow, used for highlights and rewards.
  static const Color sunshine = Color(0xFFFFC93C);

  /// Orange, used for hints and secondary calls to action.
  static const Color tangerine = Color(0xFFFF8A3D);

  /// Pink-red, used for errors shown in a friendly way.
  static const Color berry = Color(0xFFE5446D);

  /// Purple, the brand seed color.
  static const Color grape = Color(0xFF7B5CFA);

  /// Blue, used for navigation and information.
  static const Color ocean = Color(0xFF2F80ED);

  /// Teal, used for success states.
  static const Color mint = Color(0xFF2EC4B6);

  /// Very dark violet used for text on light backgrounds.
  static const Color ink = Color(0xFF1E1B3A);

  /// Very light violet background.
  static const Color cloud = Color(0xFFF7F5FF);
}
