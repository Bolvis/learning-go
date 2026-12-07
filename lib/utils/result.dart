/// The return type of every fallible repository and service method.
///
/// Callers use exhaustive pattern matching instead of try/catch:
///
/// ```dart
/// switch (await repository.loadLesson(id)) {
///   case Ok(:final value):
///     _lesson = value;
///   case Err(:final error):
///     _error = error;
/// }
/// ```
///
/// See ADR-0005.
sealed class Result<T> {
  const Result();

  /// A successful result carrying [value].
  const factory Result.ok(T value) = Ok<T>._;

  /// A failed result carrying [error].
  const factory Result.error(Exception error) = Err<T>._;
}

/// The success case of [Result].
final class Ok<T> extends Result<T> {
  const Ok._(this.value);

  /// The returned value.
  final T value;

  @override
  String toString() => 'Result<$T>.ok($value)';
}

/// The failure case of [Result].
final class Err<T> extends Result<T> {
  const Err._(this.error);

  /// The exception that caused the failure.
  final Exception error;

  @override
  String toString() => 'Result<$T>.error($error)';
}
