import '../../domain/models/program_run.dart';
import '../../utils/result.dart';

/// Runs the learner's code (ADR-0014). Language-agnostic: screens never
/// know how or where the code runs.
abstract class CodeRunnerRepository {
  /// Whether code in [programmingLanguage] can run on this device.
  bool canRun(String programmingLanguage);

  /// Runs [code] written in [programmingLanguage], feeding it [input] as
  /// if typed. Completing [stop] stops the program.
  Future<Result<ProgramRun>> run({
    required String programmingLanguage,
    required String code,
    String input = '',
    Future<void>? stop,
  });
}
