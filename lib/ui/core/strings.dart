/// Every user-facing string lives here until localization is wired up
/// (see ADR-0007). Never hard-code UI text inside widgets.
abstract final class AppStrings {
  /// Application name shown in the window title and on the home screen.
  static const String appTitle = 'Learning Go';

  /// Friendly subtitle on the home screen.
  static const String homeTagline =
      'Small steps, bright colors, real code. Let’s learn together!';

  /// Label of the language currently available.
  static const String languageGo = 'Go';

  /// Label for languages that are planned but not available yet.
  static const String comingSoon = 'More languages coming soon';
}
