import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/services/go_toolchain_service.dart';
import 'package:learning_go/domain/models/program_run.dart';
import 'package:learning_go/domain/models/run_status.dart';
import 'package:learning_go/utils/result.dart';

/// Runs the real Go toolchain; skipped where Go is not installed.
void main() {
  final hasGo =
      Process.runSync('go', ['version'], runInShell: true).exitCode == 0;
  final skip = hasGo ? false : 'Go is not installed';
  const service = GoToolchainService(runTimeout: Duration(seconds: 3));

  Future<ProgramRun> run(
    String code, {
    String input = '',
    Future<void>? stop,
  }) async {
    final result = await service.run(code: code, input: input, stop: stop);
    return switch (result) {
      Ok(:final value) => value,
      Err(:final error) => throw error,
    };
  }

  const timeout = Timeout(Duration(minutes: 2));

  test(
    'runs a program and returns what it printed',
    () async {
      final outcome = await run('''
package main

import "fmt"

func main() {
\tfmt.Println("Hello, world!")
}
''');

      expect(outcome.status, RunStatus.finished);
      expect(outcome.output, 'Hello, world!\n');
      expect(outcome.exitCode, 0);
    },
    skip: skip,
    timeout: timeout,
  );

  test(
    'feeds the input to the program',
    () async {
      final outcome = await run('''
package main

import "fmt"

func main() {
\tvar name string
\tfmt.Scanln(&name)
\tfmt.Println("Hi " + name + "!")
}
''', input: 'Ala');

      expect(outcome.output, 'Hi Ala!\n');
    },
    skip: skip,
    timeout: timeout,
  );

  test(
    'reports compile errors without the Go header',
    () async {
      final outcome = await run('package main\n\nfunc main() {\n\tx := 1\n}\n');

      expect(outcome.status, RunStatus.compileError);
      expect(outcome.errors, contains('declared and not used'));
      expect(outcome.errors, isNot(contains('command-line-arguments')));
    },
    skip: skip,
    timeout: timeout,
  );

  test(
    'reports the exit code of a failing program',
    () async {
      final outcome = await run('''
package main

import "os"

func main() {
\tos.Exit(3)
}
''');

      expect(outcome.status, RunStatus.finished);
      expect(outcome.exitCode, 3);
    },
    skip: skip,
    timeout: timeout,
  );

  test(
    'stops a program that runs too long',
    () async {
      final outcome = await run(
        'package main\n\nfunc main() {\n\tfor {\n\t}\n}\n',
      );

      expect(outcome.status, RunStatus.timedOut);
      expect(outcome.exitCode, isNull);
    },
    skip: skip,
    timeout: timeout,
  );

  test(
    'stops a program that prints too much',
    () async {
      final outcome = await run('''
package main

import "fmt"

func main() {
\tfor {
\t\tfmt.Println("again")
\t}
}
''');

      expect(outcome.isTruncated, isTrue);
      expect(outcome.output.length, lessThanOrEqualTo(service.maxOutputBytes));
      expect(outcome.exitCode, isNull);
    },
    skip: skip,
    timeout: timeout,
  );

  test(
    'stops the program on request',
    () async {
      final stop = Completer<void>();
      final running = run(
        'package main\n\nimport "time"\n\nfunc main() {\n\ttime.Sleep(time.Hour)\n}\n',
        stop: stop.future,
      );
      await Future<void>.delayed(const Duration(milliseconds: 200));
      stop.complete();

      expect((await running).status, RunStatus.stopped);
    },
    skip: skip,
    timeout: timeout,
  );
}
