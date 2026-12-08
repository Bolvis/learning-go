import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/data/models/code_run_unsupported_exception.dart';
import 'package:learning_go/data/repositories/code_runner_repository_local.dart';
import 'package:learning_go/data/services/go_toolchain_service.dart';
import 'package:learning_go/utils/result.dart';

void main() {
  const repository = CodeRunnerRepositoryLocal(
    goToolchainService: GoToolchainService(),
  );

  test('can run Go on desktop, but no other language', () {
    // Tests run on a desktop OS.
    expect(repository.canRun('go'), isTrue);
    expect(repository.canRun('python'), isFalse);
  });

  test('refuses languages it has no runner for', () async {
    final result = await repository.run(
      programmingLanguage: 'python',
      code: 'print("hi")',
    );

    expect(
      result,
      isA<Err<Object?>>().having(
        (err) => err.error,
        'error',
        isA<CodeRunUnsupportedException>(),
      ),
    );
  });
}
