import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/generated/app_localizations.dart';
import 'ui/core/theme/app_theme.dart';

/// Root widget: wires theme, localization and routing together.
class LearningGoApp extends StatelessWidget {
  /// Creates the root application widget.
  const LearningGoApp({required this.router, super.key});

  /// The router, created once in `main.dart` (or by a test).
  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      // The UI follows the device language; unsupported languages fall back
      // to English, the first supported locale (ADR-0019).
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    );
  }
}
