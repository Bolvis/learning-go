import 'package:material_ui/material_ui.dart';

import '../../domain/models/course.dart';

/// The language to show [course] in, given the app's current language
/// (ADR-0020). Resolve every course text with it, so a screen never mixes
/// languages.
String contentLanguageOf(BuildContext context, Course course) =>
    course.contentLanguage(Localizations.localeOf(context).languageCode);
