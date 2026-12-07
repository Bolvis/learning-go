import 'package:material_ui/material_ui.dart';

import '../../../domain/models/course.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../content_language.dart';

/// Shows [child] (a course or lesson screen) with the app's labels in the
/// language the course is displayed in, so buttons and headings never
/// mix with course text in another language (ADR-0020).
///
/// Changes nothing when the course is shown in the app's language, or
/// when the app has no translation for the course's language.
class ContentLanguageScope extends StatelessWidget {
  /// Creates the scope for [course]; `null` while it is loading.
  const ContentLanguageScope({
    required this.course,
    required this.child,
    super.key,
  });

  /// The course shown below, if loaded.
  final Course? course;

  /// The screen.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final course = this.course;
    if (course == null) {
      return child;
    }
    final appLanguage = Localizations.localeOf(context).languageCode;
    final language = contentLanguageOf(context, course);
    final isSupported = AppLocalizations.supportedLocales.any(
      (locale) => locale.languageCode == language,
    );
    if (language == appLanguage || !isSupported) {
      return child;
    }
    return Localizations.override(
      context: context,
      locale: Locale(language),
      child: child,
    );
  }
}
