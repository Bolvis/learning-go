import 'dart:async';

import 'package:learning_go/data/repositories/code_runner_repository.dart';
import 'package:learning_go/domain/models/program_run.dart';
import 'package:learning_go/domain/models/run_status.dart';
import 'package:learning_go/utils/result.dart';

/// [CodeRunnerRepository] returning a configured result.
class FakeCodeRunnerRepository implements CodeRunnerRepository {
  /// Creates the fake.
  FakeCodeRunnerRepository({this.isSupported = true});

  /// What [canRun] returns.
  bool isSupported;

  /// What [run] returns.
  Result<ProgramRun> result = const Result.ok(
    ProgramRun(status: RunStatus.finished, output: 'Hello\n', exitCode: 0),
  );

  /// When set, [run] waits for it (or for its stop signal) before
  /// returning, so tests can see the running state.
  Completer<void>? gate;

  /// The code and input of the latest [run].
  ({String code, String input})? lastRequest;

  @override
  bool canRun(String programmingLanguage) => isSupported;

  @override
  Future<Result<ProgramRun>> run({
    required String programmingLanguage,
    required String code,
    String input = '',
    Future<void>? stop,
  }) async {
    lastRequest = (code: code, input: input);
    final gate = this.gate;
    if (gate != null) {
      final stopped = await Future.any([
        gate.future.then((_) => false),
        if (stop != null) stop.then((_) => true),
      ]);
      if (stopped) {
        return const Result.ok(ProgramRun(status: RunStatus.stopped));
      }
    }
    return result;
  }
}
