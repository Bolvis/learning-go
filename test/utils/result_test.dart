import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/utils/result.dart';

void main() {
  group('Result', () {
    test('ok carries its value', () {
      const result = Result<int>.ok(42);

      final value = switch (result) {
        Ok(:final value) => value,
        Err() => -1,
      };

      expect(value, 42);
    });

    test('error carries its exception', () {
      final exception = Exception('boom');
      final result = Result<int>.error(exception);

      final error = switch (result) {
        Ok() => null,
        Err(:final error) => error,
      };

      expect(error, same(exception));
    });
  });
}
