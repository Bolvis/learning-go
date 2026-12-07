import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Extra theme colors that Material's [ColorScheme] has no slot for, such
/// as the rotating accent colors given to lessons and chapters.
///
/// Read it with `Theme.of(context).extension<PlaygroundColors>()!`.
@immutable
class PlaygroundColors extends ThemeExtension<PlaygroundColors> {
  /// Creates a set of playground colors.
  const PlaygroundColors({required this.accents});

  /// The default accent rotation.
  static const PlaygroundColors standard = PlaygroundColors(
    accents: [
      AppColors.grape,
      AppColors.ocean,
      AppColors.mint,
      AppColors.sunshine,
      AppColors.tangerine,
      AppColors.berry,
    ],
  );

  /// Accent colors, cycled through by index.
  final List<Color> accents;

  /// Returns the accent for [index], wrapping around the list.
  Color accentAt(int index) => accents[index % accents.length];

  @override
  PlaygroundColors copyWith({List<Color>? accents}) =>
      PlaygroundColors(accents: accents ?? this.accents);

  @override
  PlaygroundColors lerp(PlaygroundColors? other, double t) {
    if (other == null) {
      return this;
    }
    return PlaygroundColors(
      accents: [
        for (var i = 0; i < accents.length; i++)
          Color.lerp(accents[i], other.accentAt(i), t)!,
      ],
    );
  }
}
