import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/repositories/code_runner_repository.dart';
import '../data/repositories/code_runner_repository_local.dart';
import '../data/repositories/course_repository.dart';
import '../data/repositories/course_repository_local.dart';
import '../data/services/course_asset_service.dart';
import '../data/services/course_file_service.dart';
import '../data/services/course_storage_service.dart';
import '../data/services/go_toolchain_service.dart';
import '../domain/use_cases/check_solution_use_case.dart';

/// App-wide dependencies (ADR-0004). The only place that knows concrete
/// implementations.
List<SingleChildWidget> get providers => [
  Provider(
    create: (context) =>
        CourseStorageService(preferences: SharedPreferencesAsync()),
  ),
  Provider(create: (context) => const CourseFileService()),
  Provider(create: (context) => CourseAssetService(bundle: rootBundle)),
  Provider<CourseRepository>(
    create: (context) => CourseRepositoryLocal(
      storageService: context.read(),
      fileService: context.read(),
      assetService: context.read(),
    ),
  ),
  Provider(create: (context) => const GoToolchainService()),
  Provider<CodeRunnerRepository>(
    create: (context) =>
        CodeRunnerRepositoryLocal(goToolchainService: context.read()),
  ),
  Provider(
    create: (context) =>
        CheckSolutionUseCase(codeRunnerRepository: context.read()),
  ),
];
