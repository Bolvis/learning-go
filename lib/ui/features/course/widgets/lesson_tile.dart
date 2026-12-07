import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/lesson.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/color_pair.dart';

/// One numbered lesson in a course's lesson list.
class LessonTile extends StatelessWidget {
  /// Creates the tile.
  const LessonTile({
    required this.lesson,
    required this.number,
    required this.accent,
    required this.onTap,
    super.key,
  });

  /// The lesson shown.
  final Lesson lesson;

  /// 1-based position in the course.
  final int number;

  /// Colors of the number badge.
  final ColorPair accent;

  /// Called when the tile is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        minTileHeight: 72,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.medium,
        ),
        leading: CircleAvatar(
          backgroundColor: accent.background,
          foregroundColor: accent.foreground,
          child: Text(
            '$number',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
        ),
        title: Text(
          lesson.title,
          style: Theme.of(context).textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
