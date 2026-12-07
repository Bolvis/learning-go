import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/course.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/content_language.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/playground_colors.dart';

/// A colorful card for one course in the course list.
class CourseCard extends StatelessWidget {
  /// Creates the card.
  const CourseCard({
    required this.course,
    required this.onOpen,
    required this.onDelete,
    super.key,
  });

  /// The course shown.
  final Course course;

  /// Called when the card is tapped.
  final VoidCallback onOpen;

  /// Called when the user chooses "Delete course".
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final accent = PlaygroundColors.of(context).accentFor(course.id);
    final language = contentLanguageOf(context, course);
    final description = course.description.resolve(language);

    return Card(
      margin: EdgeInsets.zero,
      color: accent.background,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.large,
            AppSpacing.medium,
            AppSpacing.small,
            AppSpacing.large,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      course.title.resolve(language),
                      style: textTheme.headlineSmall?.copyWith(
                        color: accent.foreground,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  PopupMenuButton<VoidCallback>(
                    tooltip: strings.courseOptions,
                    iconColor: accent.foreground,
                    onSelected: (action) => action(),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: onDelete,
                        child: ListTile(
                          leading: const Icon(Icons.delete_outline_rounded),
                          title: Text(strings.deleteCourse),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              if (description.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.small),
                Text(
                  description,
                  style: textTheme.bodyLarge?.copyWith(
                    color: accent.foreground,
                  ),
                ),
              ],
              const SizedBox(height: AppSpacing.medium),
              Text(
                [
                  strings.lessonCount(course.lessons.length),
                  if (course.author.isNotEmpty) strings.byAuthor(course.author),
                ].join('  ·  '),
                style: textTheme.labelLarge?.copyWith(
                  color: accent.foreground,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
