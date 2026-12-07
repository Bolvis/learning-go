import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_dimens.dart';
import 'playground_colors.dart';

/// Builds the app's light and dark [ThemeData] (Material 3).
abstract final class AppTheme {
  /// Medium contrast: noticeably crisper text than Material's default
  /// while keeping the colors bright (ADR-0018).
  static const double contrastLevel = 0.5;

  /// The light theme.
  static ThemeData light() => _build(Brightness.light);

  /// The dark theme.
  static ThemeData dark() => _build(Brightness.dark);

  /// The color scheme for [brightness]; exposed for the contrast test.
  static ColorScheme colorScheme(Brightness brightness) => ColorScheme.fromSeed(
    seedColor: AppColors.grape,
    brightness: brightness,
    contrastLevel: contrastLevel,
  );

  static ThemeData _build(Brightness brightness) {
    final colorScheme = AppTheme.colorScheme(brightness);
    final isLight = brightness == Brightness.light;
    // Start from Material's theme so custom text styles keep its fonts.
    final base = ThemeData(colorScheme: colorScheme);
    final buttonText = (base.textTheme.labelLarge ?? const TextStyle())
        .copyWith(fontSize: 16, fontWeight: FontWeight.w700);
    const buttonPadding = EdgeInsets.symmetric(
      horizontal: AppSpacing.large,
      vertical: AppSpacing.small,
    );
    // 48 px minimum keeps every tap target accessible.
    const buttonMinimumSize = Size(64, 48);

    return base.copyWith(
      scaffoldBackgroundColor: isLight ? AppColors.cloud : null,
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.large),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.small),
        ),
        labelStyle: base.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: const StadiumBorder(),
          minimumSize: buttonMinimumSize,
          padding: buttonPadding,
          textStyle: buttonText,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: const StadiumBorder(),
          minimumSize: buttonMinimumSize,
          padding: buttonPadding,
          textStyle: buttonText,
          side: BorderSide(color: colorScheme.outline, width: 2),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: buttonMinimumSize,
          textStyle: buttonText,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        extendedTextStyle: buttonText,
      ),
      extensions: const [PlaygroundColors.standard],
    );
  }
}
