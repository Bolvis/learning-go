import '../../domain/models/program_run.dart';
import '../../utils/result.dart';
import '../models/code_run_unsupported_exception.dart';
import '../services/go_toolchain_service.dart';
import 'code_runner_repository.dart';

/// Runs code with toolchains installed on this computer (ADR-0014).
class CodeRunnerRepositoryLocal implements CodeRunnerRepository {
  /// Creates the repository.
  const CodeRunnerRepositoryLocal({required this._goToolchainService});

  final GoToolchainService _goToolchainService;

  static const String _go = 'go';

  @override
  bool canRun(String programmingLanguage) =>
      programmingLanguage == _go && _goToolchainService.isSupported;

  @override
  Future<Result<ProgramRun>> run({
    required String programmingLanguage,
    required String code,
    String input = '',
    Future<void>? stop,
  }) async {
    if (programmingLanguage != _go) {
      return Result.error(CodeRunUnsupportedException(programmingLanguage));
    }
    return _goToolchainService.run(code: code, input: input, stop: stop);
  }
}
