import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/domain/models/localized.dart';

void main() {
  const translated = Localized({'pl': 'Cześć', 'en': 'Hello', 'ru': 'Привет'});

  test('resolves the requested language', () {
    expect(translated.resolve('ru'), 'Привет');
  });

  test('falls back to the neutral value, then English, then any', () {
    expect(const Localized({'': 'x', 'pl': 'y'}).resolve('de'), 'x');
    expect(translated.resolve('de'), 'Hello');
    expect(const Localized({'pl': 'Cześć'}).resolve('de'), 'Cześć');
  });

  test('lists its languages without the neutral key', () {
    expect(const Localized({'': 'x', 'pl': 'y'}).languages, ['pl']);
  });

  test('compares by content', () {
    final lines = ['a'];

    expect(Localized({'en': lines}), Localized({'en': List.of(lines)}));
  });
}
