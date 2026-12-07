import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/course.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../routing/routes.dart';
import '../../../core/content_language.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/widgets/content_width.dart';
import '../../../core/widgets/error_view.dart';
import '../view_models/home_view_model.dart';
import '../view_models/import_outcome.dart';
import '../widgets/course_card.dart';
import '../widgets/delete_course_dialog.dart';
import '../widgets/empty_courses.dart';
import '../widgets/hero_header.dart';
import '../widgets/import_error_dialog.dart';

/// Landing screen: welcome banner and the list of imported courses.
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({required this.viewModel, super.key});

  /// The screen's state.
  final HomeViewModel viewModel;

  Future<void> _handleImport(
    BuildContext context,
    Future<ImportOutcome> Function() importAction,
  ) async {
    final outcome = await importAction();
    if (!context.mounted) {
      return;
    }
    switch (outcome) {
      case ImportSucceeded(:final course):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).courseImported(
                course.title.resolve(contentLanguageOf(context, course)),
              ),
            ),
          ),
        );
      case ImportCancelled():
        break;
      case ImportFailed(:final error):
        await showDialog<void>(
          context: context,
          builder: (context) => ImportErrorDialog(error: error),
        );
    }
  }

  Future<void> _confirmDelete(BuildContext context, Course course) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => DeleteCourseDialog(
        courseTitle: course.title.resolve(contentLanguageOf(context, course)),
      ),
    );
    if (confirmed ?? false) {
      await viewModel.deleteCourse(course.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: viewModel,
      builder: (context, _) {
        final hasCourses = viewModel.courses.isNotEmpty;

        return Scaffold(
          floatingActionButton: hasCourses
              ? FloatingActionButton.extended(
                  onPressed: viewModel.isImporting
                      ? null
                      : () => _handleImport(context, viewModel.importCourse),
                  icon: const Icon(Icons.file_open_rounded),
                  label: Text(strings.importCourse),
                )
              : null,
          body: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: HeroHeader()),
              if (viewModel.isLoading && !hasCourses)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (viewModel.hasError)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: ErrorView(
                    message: strings.loadFailed,
                    onRetry: viewModel.load,
                  ),
                )
              else if (!hasCourses)
                SliverToBoxAdapter(
                  child: ContentWidth(
                    child: EmptyCourses(
                      isBusy: viewModel.isImporting,
                      onImport: () =>
                          _handleImport(context, viewModel.importCourse),
                      onAddExample: () =>
                          _handleImport(context, viewModel.importExampleCourse),
                    ),
                  ),
                )
              else
                SliverToBoxAdapter(
                  child: ContentWidth(
                    child: Padding(
                      // Bottom padding keeps the last card clear of the
                      // floating button.
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.medium,
                        AppSpacing.large,
                        AppSpacing.medium,
                        AppSpacing.xLarge * 2,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Semantics(
                            header: true,
                            child: Text(
                              strings.coursesTitle,
                              style: Theme.of(context).textTheme.headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          for (final course in viewModel.courses) ...[
                            const SizedBox(height: AppSpacing.medium),
                            CourseCard(
                              course: course,
                              onOpen: () =>
                                  context.go(Routes.course(course.id)),
                              onDelete: () => _confirmDelete(context, course),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
