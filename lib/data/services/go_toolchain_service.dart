import 'dart:async';
import 'dart:convert';
import 'dart:io' hide BytesBuilder;
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;

import '../../domain/models/program_run.dart';
import '../../domain/models/run_status.dart';
import '../../utils/result.dart';
import '../models/code_run_unsupported_exception.dart';
import '../models/go_not_installed_exception.dart';

/// Builds and runs a Go program with the Go toolchain installed on this
/// computer (ADR-0014). Desktop only.
class GoToolchainService {
  /// Creates the service. The limits keep a runaway program from
  /// freezing the app.
  const GoToolchainService({
    this.buildTimeout = const Duration(seconds: 60),
    this.runTimeout = const Duration(seconds: 10),
    this.maxOutputBytes = 64 * 1024,
  });

  /// How long `go build` may take. The first build is slow while Go fills
  /// its cache.
  final Duration buildTimeout;

  /// How long the program may run.
  final Duration runTimeout;

  /// How much the program may print, per stream, before it is stopped.
  final int maxOutputBytes;

  /// Whether this platform can run a local toolchain at all.
  bool get isSupported =>
      !kIsWeb && (Platform.isLinux || Platform.isMacOS || Platform.isWindows);

  /// Builds [code] as `main.go` and runs it, feeding it [input]. Completing
  /// [stop] kills the build or the program.
  Future<Result<ProgramRun>> run({
    required String code,
    String input = '',
    Future<void>? stop,
  }) async {
    if (!isSupported) {
      return const Result.error(CodeRunUnsupportedException('go'));
    }
    final go = _findGo();
    if (go == null) {
      return const Result.error(GoNotInstalledException());
    }

    Directory? folder;
    try {
      folder = await Directory.systemTemp.createTemp('learning_go_');
      await File(_join(folder.path, 'main.go')).writeAsString(code);
      final program = _join(
        folder.path,
        Platform.isWindows ? 'program.exe' : 'program',
      );

      final build = await _execute(
        go,
        ['build', '-o', program, 'main.go'],
        folder: folder.path,
        timeout: buildTimeout,
        stop: stop,
      );
      if (build.status != RunStatus.finished) {
        return Result.ok(ProgramRun(status: build.status));
      }
      if (build.exitCode != 0) {
        return Result.ok(
          ProgramRun(
            status: RunStatus.compileError,
            errors: _cleanCompilerOutput(build.stdout + build.stderr),
          ),
        );
      }

      final run = await _execute(
        program,
        const [],
        folder: folder.path,
        timeout: runTimeout,
        stop: stop,
        input: input,
      );
      return Result.ok(
        ProgramRun(
          status: run.status,
          output: run.stdout,
          errors: run.stderr,
          exitCode: run.status == RunStatus.finished && !run.isTruncated
              ? run.exitCode
              : null,
          isTruncated: run.isTruncated,
        ),
      );
    } on Exception catch (error) {
      return Result.error(error);
    } finally {
      await _deleteQuietly(folder);
    }
  }

  Future<_ProcessOutcome> _execute(
    String executable,
    List<String> arguments, {
    required String folder,
    required Duration timeout,
    Future<void>? stop,
    String? input,
  }) async {
    final process = await Process.start(
      executable,
      arguments,
      workingDirectory: folder,
      // No C compiler needed; beginners rarely have one installed.
      environment: const {'CGO_ENABLED': '0'},
    );
    final stdout = _OutputCapture(maxOutputBytes);
    final stderr = _OutputCapture(maxOutputBytes);
    final overflow = Completer<RunStatus>();
    void onChunk(_OutputCapture capture, List<int> chunk) {
      if (!capture.add(chunk) && !overflow.isCompleted) {
        overflow.complete(RunStatus.finished);
      }
    }

    final stdoutDone = process.stdout
        .listen((chunk) => onChunk(stdout, chunk))
        .asFuture<void>();
    final stderrDone = process.stderr
        .listen((chunk) => onChunk(stderr, chunk))
        .asFuture<void>();

    if (input != null && input.isNotEmpty) {
      process.stdin.add(utf8.encode(input.endsWith('\n') ? input : '$input\n'));
    }
    // The program may exit before reading its input; that's fine.
    unawaited(process.stdin.close().then<void>((_) {}, onError: (_) {}));

    final timeoutReached = Completer<RunStatus>();
    final timer = Timer(
      timeout,
      () => timeoutReached.complete(RunStatus.timedOut),
    );
    final status = await Future.any([
      process.exitCode.then((_) => RunStatus.finished),
      timeoutReached.future,
      overflow.future,
      if (stop != null) stop.then((_) => RunStatus.stopped),
    ]);
    timer.cancel();

    final mustKill = status != RunStatus.finished || overflow.isCompleted;
    if (mustKill) {
      process.kill(ProcessSignal.sigkill);
    }
    final exitCode = await process.exitCode;
    // Grandchild processes may keep the pipes open after a kill.
    await Future.wait([stdoutDone, stderrDone])
        .timeout(const Duration(seconds: 2), onTimeout: () => const []);

    return _ProcessOutcome(
      status: status,
      exitCode: exitCode,
      stdout: stdout.text,
      stderr: stderr.text,
      isTruncated: stdout.isTruncated || stderr.isTruncated,
    );
  }

  /// Drops the `# command-line-arguments` header Go prints above compile
  /// errors; it means nothing to a beginner.
  String _cleanCompilerOutput(String output) => const LineSplitter()
      .convert(output)
      .where((line) => !line.startsWith('# '))
      .join('\n')
      .trim();

  /// Finds the `go` executable on `PATH` or in the usual install folders.
  String? _findGo() {
    final executable = Platform.isWindows ? 'go.exe' : 'go';
    final environment = Platform.environment;
    final home = environment['HOME'] ?? environment['USERPROFILE'] ?? '';
    final folders = [
      ...?environment['PATH']?.split(Platform.isWindows ? ';' : ':'),
      if (environment['GOROOT'] case final goRoot?) _join(goRoot, 'bin'),
      if (Platform.isWindows) ...[
        r'C:\Program Files\Go\bin',
        if (environment['LOCALAPPDATA'] case final appData?)
          _join(appData, r'Programs\Go\bin'),
      ] else ...[
        '/usr/local/go/bin',
        '/opt/homebrew/bin',
        '/usr/local/bin',
        '/usr/bin',
        '/snap/bin',
        if (home.isNotEmpty) _join(home, 'go/bin'),
      ],
    ];
    for (final folder in folders) {
      if (folder.isEmpty) {
        continue;
      }
      final candidate = _join(folder, executable);
      if (File(candidate).existsSync()) {
        return candidate;
      }
    }
    return null;
  }

  String _join(String folder, String name) =>
      '$folder${Platform.pathSeparator}$name';

  Future<void> _deleteQuietly(Directory? folder) async {
    if (folder == null) {
      return;
    }
    try {
      await folder.delete(recursive: true);
    } on FileSystemException {
      // A leftover temporary folder is harmless; the OS cleans it up.
    }
  }
}

class _ProcessOutcome {
  const _ProcessOutcome({
    required this.status,
    required this.exitCode,
    required this.stdout,
    required this.stderr,
    required this.isTruncated,
  });

  final RunStatus status;
  final int exitCode;
  final String stdout;
  final String stderr;
  final bool isTruncated;
}

/// Collects up to [maxBytes] of a process's output stream.
class _OutputCapture {
  _OutputCapture(this.maxBytes);

  final int maxBytes;
  final BytesBuilder _bytes = BytesBuilder(copy: false);
  bool isTruncated = false;

  /// Adds [chunk]; returns `false` once the limit is exceeded.
  bool add(List<int> chunk) {
    if (isTruncated) {
      return false;
    }
    final room = maxBytes - _bytes.length;
    if (chunk.length > room) {
      _bytes.add(chunk.sublist(0, room));
      isTruncated = true;
      return false;
    }
    _bytes.add(chunk);
    return true;
  }

  String get text => utf8.decode(_bytes.toBytes(), allowMalformed: true);
}
