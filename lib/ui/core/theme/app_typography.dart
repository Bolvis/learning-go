import 'package:material_ui/material_ui.dart';

/// Text styles that Material's [TextTheme] has no slot for.
abstract final class AppTypography {
  /// Monospace font for code, with fallbacks for every platform.
  static const String codeFontFamily = 'monospace';

  /// Fallback fonts for [codeFontFamily].
  static const List<String> codeFontFallback = [
    'Menlo',
    'Consolas',
    'DejaVu Sans Mono',
    'Roboto Mono',
    'Courier New',
  ];

  /// Style for code and terminal text in [color].
  static TextStyle code(Color color) => TextStyle(
    fontFamily: codeFontFamily,
    fontFamilyFallback: codeFontFallback,
    fontSize: 15,
    height: 1.4,
    color: color,
  );
}
