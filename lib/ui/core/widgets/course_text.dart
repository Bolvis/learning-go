import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Text written by a course author. Parts wrapped in backticks, like
/// `fmt.Println`, are shown as inline code (see docs/courses/README.md).
class CourseText extends StatelessWidget {
  /// Creates the text.
  const CourseText(this.text, {this.style, super.key});

  /// The author's text, possibly with `backtick` code spans.
  final String text;

  /// Style of the normal text.
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final parts = text.split('`');
    // An odd number of backticks leaves the last one unmatched: show it.
    final isBalanced = parts.length.isOdd;
    final codeStyle = AppTypography.code(AppColors.code.foreground).copyWith(
      fontSize: style?.fontSize,
      backgroundColor: AppColors.code.background,
    );

    return Text.rich(
      TextSpan(
        style: style,
        children: [
          for (final (index, part) in parts.indexed)
            if (index.isOdd && (isBalanced || index < parts.length - 1))
              TextSpan(text: ' $part ', style: codeStyle)
            else
              TextSpan(text: index.isOdd ? '`$part' : part),
        ],
      ),
    );
  }
}
