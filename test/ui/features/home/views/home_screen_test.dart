import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/app.dart';
import 'package:learning_go/l10n/generated/app_localizations.dart';

void main() {
  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('home screen greets the learner in ${locale.languageCode}', (
      tester,
    ) async {
      tester.platformDispatcher.localesTestValue = [locale];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);

      await tester.pumpWidget(const LearningGoApp());

      final strings = lookupAppLocalizations(locale);
      expect(find.text(strings.appTitle), findsOneWidget);
      expect(find.text(strings.homeTagline), findsOneWidget);
      expect(find.text(strings.languageGo), findsOneWidget);
      expect(find.text(strings.comingSoon), findsOneWidget);
    });
  }

  testWidgets('falls back to English for an unsupported device language', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = [const Locale('de')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);

    await tester.pumpWidget(const LearningGoApp());

    final english = lookupAppLocalizations(const Locale('en'));
    expect(find.text(english.homeTagline), findsOneWidget);
  });
}
