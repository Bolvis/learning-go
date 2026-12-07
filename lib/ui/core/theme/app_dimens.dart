/// Spacing scale. Use these instead of magic numbers in paddings and gaps.
abstract final class AppSpacing {
  /// 4 logical pixels.
  static const double xSmall = 4;

  /// 8 logical pixels.
  static const double small = 8;

  /// 16 logical pixels.
  static const double medium = 16;

  /// 24 logical pixels.
  static const double large = 24;

  /// 40 logical pixels.
  static const double xLarge = 40;
}

/// Corner radius scale. The app is deliberately rounded and soft.
abstract final class AppRadii {
  /// Small elements such as chips.
  static const double small = 12;

  /// Cards and panels.
  static const double large = 24;
}

/// Layout limits.
abstract final class AppLayout {
  /// Content never gets wider than this, so lines stay readable on
  /// desktop and tablets.
  static const double contentMaxWidth = 840;
}
