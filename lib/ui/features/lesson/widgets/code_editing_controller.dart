import 'package:material_ui/material_ui.dart';

import '../../../core/theme/syntax_highlighter.dart';

/// A text controller that shows its text with syntax highlighting.
class CodeEditingController extends TextEditingController {
  /// Creates the controller for code colored by [highlighter].
  CodeEditingController({required this.highlighter, super.text});

  /// Colors the code.
  final SyntaxHighlighter highlighter;

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    // While an input method composes a word, keep its underline.
    if (withComposing && value.isComposingRangeValid) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    return highlighter.highlight(text, style);
  }
}
