import 'package:material_ui/material_ui.dart';

/// A background color and the text/icon color that is readable on it
/// (contrast ≥ 4.5:1, checked by `contrast_test.dart`, ADR-0018).
@immutable
class ColorPair {
  /// Creates a color pair.
  const ColorPair({required this.background, required this.foreground});

  /// Fill color.
  final Color background;

  /// Text and icon color for content on [background].
  final Color foreground;

  /// Interpolates between two pairs, for theme animations.
  static ColorPair lerp(ColorPair a, ColorPair b, double t) => ColorPair(
    background: Color.lerp(a.background, b.background, t) ?? b.background,
    foreground: Color.lerp(a.foreground, b.foreground, t) ?? b.foreground,
  );
}
