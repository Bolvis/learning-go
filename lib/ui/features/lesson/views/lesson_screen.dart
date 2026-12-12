import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/course.dart';
import '../../../../domain/models/lesson.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../routing/routes.dart';
import '../../../core/content_language.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/playground_colors.dart';
import '../../../core/widgets/code_block.dart';
import '../../../core/widgets/content_language_scope.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/course_text.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/section_card.dart';
import '../view_models/lesson_view_model.dart';
import '../widgets/code_playground.dart';
import '../widgets/hints_section.dart';
import '../widgets/lesson_navigation.dart';
import '../widgets/terminal_view.dart';

/// One lesson: explanation, task, example run, a code editor to run the
/// learner's code (where possible), hints and solution.
class LessonScreen extends StatelessWidget {
  /// Creates the screen.
  const LessonScreen({required this.viewModel, super.key});

  /// The screen's state.
  final LessonViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final accent = PlaygroundColors.of(context).accentFor(viewModel.courseId);

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final course = viewModel.course;
        final lesson = viewModel.lesson;
        final language = course == null
            ? ''
            : contentLanguageOf(context, course);

        return ContentLanguageScope(
          course: course,
          child: Scaffold(
            appBar: AppBar(
              backgroundColor: accent.background,
              foregroundColor: accent.foreground,
              title: Text(
                lesson?.title.resolve(language) ?? '',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
            body: switch ((viewModel.isLoading, course, lesson)) {
              (true, _, _) => const Center(child: CircularProgressIndicator()),
              (false, final course?, final lesson?) => _LessonContent(
                viewModel: viewModel,
                course: course,
                lesson: lesson,
              ),
              _ => ErrorView(message: strings.lessonNotFound),
            },
          ),
        );
      },
    );
  }
}

class _LessonContent extends StatelessWidget {
  const _LessonContent({
    required this.viewModel,
    required this.course,
    required this.lesson,
  });

  final LessonViewModel viewModel;
  final Course course;
  final Lesson lesson;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final accent = PlaygroundColors.of(context).accentFor(course.id);
    final language = contentLanguageOf(context, course);
    final starterCode = lesson.starterCode.resolve(language);
    final exampleRun = lesson.exampleRun.resolve(language);
    final hints = lesson.hints.resolve(language);
    final solution = lesson.solution.resolve(language);
    final previousLessonId = viewModel.previousLessonId;
    final nextLessonId = viewModel.nextLessonId;
    const gap = SizedBox(height: AppSpacing.medium);

    return ListView(
      padding: const EdgeInsets.all(AppSpacing.medium),
      children: [
        ContentWidth(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                strings.lessonProgress(
                  viewModel.lessonIndex + 1,
                  course.lessons.length,
                ),
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              gap,
              SectionCard(
                title: strings.sectionExplanation,
                icon: Icons.menu_book_rounded,
                accent: AppColors.oceanDeepPair,
                child: CourseText(
                  lesson.explanation.resolve(language),
                  style: textTheme.bodyLarge,
                ),
              ),
              gap,
              SectionCard(
                title: strings.sectionTask,
                icon: Icons.flag_rounded,
                accent: accent,
                child: CourseText(
                  lesson.task.resolve(language),
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (exampleRun.isNotEmpty) ...[
                gap,
                SectionCard(
                  title: strings.sectionExampleRun,
                  icon: Icons.terminal_rounded,
                  accent: AppColors.mintPair,
                  child: TerminalView(lines: exampleRun),
                ),
              ],
              if (viewModel.canRunCode) ...[
                gap,
                SectionCard(
                  title: strings.sectionYourCode,
                  icon: Icons.code_rounded,
                  accent: AppColors.grapeDeepPair,
                  child: CodePlayground(
                    key: ValueKey('${lesson.id}/$language'),
                    programmingLanguage: course.programmingLanguage,
                    starterCode: starterCode,
                    exampleInputs: [
                      for (final line in exampleRun)
                        if (line.isInput) line.text,
                    ],
                    isRunning: viewModel.isRunning,
                    lastRun: viewModel.lastRun,
                    runError: viewModel.runError,
                    onRun: (code, input) =>
                        viewModel.run(code: code, input: input),
                    onStop: viewModel.stopRun,
                    isChecking: viewModel.isChecking,
                    lastCheck: viewModel.lastCheck,
                    onCheck: viewModel.canCheck
                        ? (code) =>
                              viewModel.check(code: code, language: language)
                        : null,
                  ),
                ),
              ] else ...[
                if (starterCode.isNotEmpty) ...[
                  gap,
                  SectionCard(
                    title: strings.sectionStarterCode,
                    icon: Icons.code_rounded,
                    accent: AppColors.grapeDeepPair,
                    child: CodeBlock(
                      code: starterCode,
                      programmingLanguage: course.programmingLanguage,
                    ),
                  ),
                ],
                gap,
                Text(strings.runInEditorNote, style: textTheme.bodyMedium),
              ],
              if (hints.isNotEmpty) ...[
                gap,
                SectionCard(
                  title: strings.sectionHints,
                  icon: Icons.lightbulb_rounded,
                  accent: AppColors.tangerinePair,
                  child: HintsSection(
                    hints: hints,
                    revealedCount: viewModel.revealedHintCount,
                    onReveal: viewModel.revealNextHint,
                  ),
                ),
              ],
              if (solution.isNotEmpty) ...[
                gap,
                SectionCard(
                  title: strings.sectionSolution,
                  icon: Icons.check_circle_rounded,
                  accent: AppColors.mintDeepPair,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: OutlinedButton.icon(
                          onPressed: viewModel.toggleSolution,
                          icon: Icon(
                            viewModel.isSolutionVisible
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                          ),
                          label: Text(
                            viewModel.isSolutionVisible
                                ? strings.hideSolution
                                : strings.showSolution,
                          ),
                        ),
                      ),
                      if (viewModel.isSolutionVisible) ...[
                        const SizedBox(height: AppSpacing.medium),
                        CodeBlock(
                          code: solution,
                          programmingLanguage: course.programmingLanguage,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.large),
              LessonNavigation(
                onPrevious: previousLessonId == null
                    ? null
                    : () => context.go(
                        Routes.lesson(course.id, previousLessonId),
                      ),
                onNext: nextLessonId == null
                    ? null
                    : () => context.go(Routes.lesson(course.id, nextLessonId)),
              ),
              const SizedBox(height: AppSpacing.large),
            ],
          ),
        ),
      ],
    );
  }
}
