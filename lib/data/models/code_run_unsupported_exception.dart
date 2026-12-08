/// The error of a `Result` when code can't be run here: on web and
/// mobile, or for a programming language without a runner.
class CodeRunUnsupportedException implements Exception {
  /// Creates the exception for [programmingLanguage].
  const CodeRunUnsupportedException(this.programmingLanguage);

  /// The language that was to be run.
  final String programmingLanguage;

  @override
  String toString() => 'CodeRunUnsupportedException($programmingLanguage)';
}
