/// The error of a `Result` when code should run but the Go toolchain
/// can't be found on this computer.
class GoNotInstalledException implements Exception {
  /// Creates the exception.
  const GoNotInstalledException();

  @override
  String toString() => 'GoNotInstalledException()';
}
