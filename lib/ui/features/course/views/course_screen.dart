import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../../routing/routes.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/playground_colors.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/error_view.dart';
import '../view_models/course_view_model.dart';
import '../widgets/lesson_tile.dart';

/// Shows one course: its description and numbered lessons.
class CourseScreen extends StatelessWidget {
  /// Creates the screen.
  const CourseScreen({required this.viewModel, super.key});

  /// The screen's state.
  final CourseViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final accent = PlaygroundColors.of(context).accentFor(viewModel.courseId);
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final course = viewModel.course;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: accent.background,
            foregroundColor: accent.foreground,
            title: Text(
              course?.title ?? '',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
          body: switch ((viewModel.isLoading, course)) {
            (true, _) => const Center(child: CircularProgressIndicator()),
            (false, null) => ErrorView(
              message: strings.courseNotFound,
              onRetry: viewModel.load,
            ),
            (false, final course?) => ListView(
              padding: const EdgeInsets.all(AppSpacing.medium),
              children: [
                ContentWidth(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (course.description.isNotEmpty)
                        Text(course.description, style: textTheme.bodyLarge),
                      if (course.author.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.small),
                        Text(
                          strings.byAuthor(course.author),
                          style: textTheme.labelLarge,
                        ),
                      ],
                      const SizedBox(height: AppSpacing.large),
                      Semantics(
                        header: true,
                        child: Text(
                          strings.lessonsHeading,
                          style: textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      for (final (index, lesson) in course.lessons.indexed) ...[
                        const SizedBox(height: AppSpacing.small),
                        LessonTile(
                          lesson: lesson,
                          number: index + 1,
                          accent: accent,
                          onTap: () =>
                              context.go(Routes.lesson(course.id, lesson.id)),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          },
        );
      },
    );
  }
}
