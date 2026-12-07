import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/ui/core/theme/app_colors.dart';
import 'package:learning_go/ui/core/theme/app_theme.dart';
import 'package:learning_go/ui/core/theme/playground_colors.dart';
import 'package:material_ui/material_ui.dart';

/// WCAG 2 contrast ratio between two opaque colors.
double contrastRatio(Color a, Color b) {
  final first = a.computeLuminance();
  final second = b.computeLuminance();
  final lighter = first > second ? first : second;
  final darker = first > second ? second : first;
  return (lighter + 0.05) / (darker + 0.05);
}

/// WCAG AA for normal text (ADR-0018).
const double minimumContrast = 4.5;

Matcher readableOn(Color background) => predicate<Color>(
  (foreground) => contrastRatio(foreground, background) >= minimumContrast,
  'has contrast ≥ $minimumContrast on $background',
);

void main() {
  test('every AppColors pair is readable', () {
    for (final pair in AppColors.allPairs) {
      expect(pair.foreground, readableOn(pair.background));
    }
  });

  test('every course accent is readable', () {
    for (final pair in PlaygroundColors.standard.accents) {
      expect(pair.foreground, readableOn(pair.background));
    }
  });

  test('text is readable on every hero gradient stop', () {
    for (final stop in AppColors.heroGradient) {
      expect(AppColors.onHeroGradient, readableOn(stop));
    }
  });

  for (final brightness in Brightness.values) {
    test('main ColorScheme pairs are readable (${brightness.name})', () {
      final scheme = AppTheme.colorScheme(brightness);
      final pairs = <(Color, Color)>[
        (scheme.primary, scheme.onPrimary),
        (scheme.primaryContainer, scheme.onPrimaryContainer),
        (scheme.secondaryContainer, scheme.onSecondaryContainer),
        (scheme.surface, scheme.onSurface),
        (scheme.surface, scheme.onSurfaceVariant),
        (scheme.surface, scheme.primary),
        (scheme.surfaceContainerLow, scheme.onSurface),
        (scheme.surfaceContainerHighest, scheme.onSurfaceVariant),
        (scheme.inverseSurface, scheme.onInverseSurface),
        (scheme.error, scheme.onError),
      ];
      for (final (background, foreground) in pairs) {
        expect(foreground, readableOn(background));
      }
    });
  }

  test('light theme text is readable on the scaffold background', () {
    final scheme = AppTheme.colorScheme(Brightness.light);

    expect(scheme.onSurface, readableOn(AppColors.cloud));
    expect(scheme.primary, readableOn(AppColors.cloud));
  });
}
