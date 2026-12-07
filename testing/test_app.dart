import 'package:learning_go/l10n/generated/app_localizations.dart';
import 'package:learning_go/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Wraps [child] with the app's theme and localizations, in [locale].
Widget testApp(Widget child, {Locale locale = const Locale('en')}) {
  return MaterialApp(
    theme: AppTheme.light(),
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: child,
  );
}
