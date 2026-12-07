import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// Enforces ADR-0019: every message exists, non-empty, in every language.
const _templateLocale = 'en';
const _translatedLocales = ['pl', 'ru'];

Map<String, Object?> _readArb(String locale) {
  final file = File('lib/l10n/app_$locale.arb');
  final decoded = jsonDecode(file.readAsStringSync());
  if (decoded is! Map<String, Object?>) {
    fail('${file.path} must contain a JSON object');
  }
  return decoded;
}

/// Message keys only: metadata (`@key`) and global attributes (`@@locale`)
/// start with `@`.
Set<String> _messageKeys(Map<String, Object?> arb) =>
    arb.keys.where((key) => !key.startsWith('@')).toSet();

void main() {
  final template = _readArb(_templateLocale);
  final templateKeys = _messageKeys(template);

  test('the ARB files are exactly English, Polish and Russian', () {
    final locales = Directory('lib/l10n')
        .listSync()
        .whereType<File>()
        .map((file) => file.uri.pathSegments.last)
        .where((name) => name.endsWith('.arb'))
        .map((name) => name.substring('app_'.length, name.length - 4))
        .toSet();

    expect(locales, {_templateLocale, ..._translatedLocales});
  });

  test('every English message has a description for translators', () {
    for (final key in templateKeys) {
      final metadata = template['@$key'];
      expect(
        metadata is Map<String, Object?> &&
            metadata['description'] is String &&
            (metadata['description']! as String).trim().isNotEmpty,
        isTrue,
        reason: '"$key" needs an "@$key": {"description": ...} entry',
      );
    }
  });

  for (final locale in [_templateLocale, ..._translatedLocales]) {
    group('app_$locale.arb', () {
      final arb = _readArb(locale);

      test('declares its locale', () {
        expect(arb['@@locale'], locale);
      });

      test('has exactly the same messages as app_en.arb', () {
        final keys = _messageKeys(arb);

        expect(
          templateKeys.difference(keys),
          isEmpty,
          reason: 'missing translations in app_$locale.arb',
        );
        expect(
          keys.difference(templateKeys),
          isEmpty,
          reason: 'keys in app_$locale.arb that app_en.arb does not have',
        );
      });

      test('has no empty messages', () {
        for (final key in _messageKeys(arb)) {
          final value = arb[key];
          expect(
            value is String && value.trim().isNotEmpty,
            isTrue,
            reason: '"$key" is empty in app_$locale.arb',
          );
        }
      });
    });
  }
}
