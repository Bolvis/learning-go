import 'package:material_ui/material_ui.dart';

import 'l10n/generated/app_localizations.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/home/views/home_screen.dart';

/// Root widget: wires theme, localization and the first screen together.
class LearningGoApp extends StatelessWidget {
  /// Creates the root application widget.
  const LearningGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      // The UI follows the device language; unsupported languages fall back
      // to English, the first supported locale (ADR-0019).
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const HomeScreen(),
    );
  }
}
