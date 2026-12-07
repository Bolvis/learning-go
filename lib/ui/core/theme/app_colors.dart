import 'package:material_ui/material_ui.dart';

import 'color_pair.dart';

/// The playful brand palette (ADR-0011, ADR-0018).
///
/// Widgets must not use raw `Color(0x...)` literals. Any color used behind
/// text must come from a [ColorPair], so the text color is always readable.
abstract final class AppColors {
  /// Warm yellow, used for highlights and rewards. Takes dark text.
  static const Color sunshine = Color(0xFFFFC93C);

  /// Orange, used for hints. Takes dark text.
  static const Color tangerine = Color(0xFFFF8A3D);

  /// Pink-red. Too light for white text: use [berryDeep] behind text.
  static const Color berry = Color(0xFFE5446D);

  /// Purple, the brand seed color.
  static const Color grape = Color(0xFF7B5CFA);

  /// Blue. Too light for white text: use [oceanDeep] behind text.
  static const Color ocean = Color(0xFF2F80ED);

  /// Teal, used for success. Takes dark text.
  static const Color mint = Color(0xFF2EC4B6);

  /// Deep purple; white text is readable on it.
  static const Color grapeDeep = Color(0xFF5B3CC4);

  /// Deep blue; white text is readable on it.
  static const Color oceanDeep = Color(0xFF1F5FB8);

  /// Deep teal; white text is readable on it.
  static const Color mintDeep = Color(0xFF0B7A70);

  /// Deep pink-red; white text is readable on it.
  static const Color berryDeep = Color(0xFFB8234F);

  /// Deep orange; white text is readable on it.
  static const Color tangerineDeep = Color(0xFFB4510A);

  /// Very dark violet used for text on light backgrounds.
  static const Color ink = Color(0xFF1E1B3A);

  /// Very light violet background.
  static const Color cloud = Color(0xFFF7F5FF);

  /// Pure white, for text on deep colors.
  static const Color white = Color(0xFFFFFFFF);

  /// Stops of the hero gradient. White text is readable on every stop.
  static const List<Color> heroGradient = [grapeDeep, oceanDeep, mintDeep];

  /// Text color on [heroGradient].
  static const Color onHeroGradient = white;

  /// Highlight chips and rewards.
  static const ColorPair sunshinePair = ColorPair(
    background: sunshine,
    foreground: ink,
  );

  /// Hints.
  static const ColorPair tangerinePair = ColorPair(
    background: tangerine,
    foreground: ink,
  );

  /// Success.
  static const ColorPair mintPair = ColorPair(
    background: mint,
    foreground: ink,
  );

  /// Neutral chip on colorful backgrounds.
  static const ColorPair cloudPair = ColorPair(
    background: cloud,
    foreground: ink,
  );

  /// Primary brand surface with white text.
  static const ColorPair grapeDeepPair = ColorPair(
    background: grapeDeep,
    foreground: white,
  );

  /// Information surface with white text.
  static const ColorPair oceanDeepPair = ColorPair(
    background: oceanDeep,
    foreground: white,
  );

  /// Success surface with white text.
  static const ColorPair mintDeepPair = ColorPair(
    background: mintDeep,
    foreground: white,
  );

  /// Friendly error surface with white text.
  static const ColorPair berryDeepPair = ColorPair(
    background: berryDeep,
    foreground: white,
  );

  /// Warm surface with white text.
  static const ColorPair tangerineDeepPair = ColorPair(
    background: tangerineDeep,
    foreground: white,
  );

  /// Code blocks and terminal output (same in light and dark theme).
  static const ColorPair code = ColorPair(background: ink, foreground: cloud);

  /// Text the user typed, shown inside a terminal.
  static const ColorPair codeInput = ColorPair(
    background: ink,
    foreground: sunshine,
  );

  /// Every pair above; the contrast test checks all of them.
  static const List<ColorPair> allPairs = [
    sunshinePair,
    tangerinePair,
    mintPair,
    cloudPair,
    grapeDeepPair,
    oceanDeepPair,
    mintDeepPair,
    berryDeepPair,
    tangerineDeepPair,
    code,
    codeInput,
  ];
}
