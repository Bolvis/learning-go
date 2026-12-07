import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'color_pair.dart';

/// Extra theme colors that Material's [ColorScheme] has no slot for, such
/// as the accent color of each course.
///
/// Read it with `PlaygroundColors.of(context)`.
@immutable
class PlaygroundColors extends ThemeExtension<PlaygroundColors> {
  /// Creates a set of playground colors.
  const PlaygroundColors({required this.accents});

  /// The default accent rotation: bright and deep colors alternate.
  static const PlaygroundColors standard = PlaygroundColors(
    accents: [
      AppColors.grapeDeepPair,
      AppColors.sunshinePair,
      AppColors.oceanDeepPair,
      AppColors.mintPair,
      AppColors.berryDeepPair,
      AppColors.tangerinePair,
      AppColors.mintDeepPair,
    ],
  );

  /// Accent color pairs, cycled through by index.
  final List<ColorPair> accents;

  /// The playground colors of the nearest theme.
  static PlaygroundColors of(BuildContext context) =>
      Theme.of(context).extension<PlaygroundColors>() ?? standard;

  /// Returns the accent for [index], wrapping around the list.
  ColorPair accentAt(int index) => accents[index % accents.length];

  /// A stable accent for [key] (e.g. a course id): the same key always
  /// gets the same color, on every run and every device.
  ColorPair accentFor(String key) => accentAt(
    key.codeUnits.fold(17, (hash, unit) => (hash * 31 + unit) & 0x3fffffff),
  );

  @override
  PlaygroundColors copyWith({List<ColorPair>? accents}) =>
      PlaygroundColors(accents: accents ?? this.accents);

  @override
  PlaygroundColors lerp(PlaygroundColors? other, double t) {
    if (other == null) {
      return this;
    }
    return PlaygroundColors(
      accents: [
        for (var i = 0; i < accents.length; i++)
          ColorPair.lerp(accents[i], other.accentAt(i), t),
      ],
    );
  }
}
