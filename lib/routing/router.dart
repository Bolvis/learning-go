import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/repositories/code_runner_repository.dart';
import '../data/repositories/course_repository.dart';
import '../domain/use_cases/check_solution_use_case.dart';
import '../ui/features/course/view_models/course_view_model.dart';
import '../ui/features/course/views/course_screen.dart';
import '../ui/features/home/view_models/home_view_model.dart';
import '../ui/features/home/views/home_screen.dart';
import '../ui/features/lesson/view_models/lesson_view_model.dart';
import '../ui/features/lesson/views/lesson_screen.dart';
import 'routes.dart';

/// Creates the app's router. Each route builds its screen and ViewModel
/// (ADR-0004, ADR-0006).
GoRouter createRouter() => GoRouter(
  initialLocation: Routes.home,
  routes: [
    GoRoute(
      path: Routes.home,
      builder: (context, state) {
        final viewModel = HomeViewModel(
          courseRepository: context.read<CourseRepository>(),
        );
        // Loading starts right away; the screen shows progress meanwhile.
        unawaited(viewModel.load());
        return HomeScreen(viewModel: viewModel);
      },
      routes: [
        GoRoute(
          path: Routes.coursePattern,
          builder: (context, state) {
            final viewModel = CourseViewModel(
              courseRepository: context.read<CourseRepository>(),
              courseId: state.pathParameters[Routes.courseIdParameter] ?? '',
            );
            unawaited(viewModel.load());
            return CourseScreen(viewModel: viewModel);
          },
          routes: [
            GoRoute(
              path: Routes.lessonPattern,
              builder: (context, state) {
                final viewModel = LessonViewModel(
                  courseRepository: context.read<CourseRepository>(),
                  codeRunnerRepository: context.read<CodeRunnerRepository>(),
                  checkSolutionUseCase: context.read<CheckSolutionUseCase>(),
                  courseId:
                      state.pathParameters[Routes.courseIdParameter] ?? '',
                  lessonId:
                      state.pathParameters[Routes.lessonIdParameter] ?? '',
                );
                unawaited(viewModel.load());
                return LessonScreen(viewModel: viewModel);
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
