import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';

/// A multi-line code field with line numbers. Tab indents instead of
/// moving focus. Long lines scroll sideways instead of wrapping, so every
/// number stays next to its line.
class CodeEditor extends StatelessWidget {
  /// Creates the editor for [controller]; use a `CodeEditingController`
  /// for syntax highlighting.
  const CodeEditor({
    required this.controller,
    this.isEnabled = true,
    super.key,
  });

  /// One indentation step. Tabs are shown as four spaces in code blocks
  /// too, and Go accepts both.
  static const String indent = '    ';

  /// Lines shown even when the code is shorter, so there is room to type.
  static const int minLines = 8;

  /// The edited code.
  final TextEditingController controller;

  /// Whether the code can be edited.
  final bool isEnabled;

  void _insertIndent() {
    final value = controller.value;
    final selection = value.selection;
    if (!selection.isValid) {
      return;
    }
    controller.value = value.replaced(selection, indent);
  }

  @override
  Widget build(BuildContext context) {
    const colors = AppColors.code;
    final style = AppTypography.code(colors.foreground);
    // The same forced line height in the editor and the gutter keeps
    // numbers aligned, even next to bold or italic code.
    final strut = StrutStyle.fromTextStyle(style, forceStrutHeight: true);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(AppRadii.small),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.medium),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LineNumbers(controller: controller, style: style, strut: strut),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(right: AppSpacing.medium),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minWidth: constraints.maxWidth - AppSpacing.medium,
                    ),
                    child: IntrinsicWidth(
                      child: _IndentingField(
                        onIndent: _insertIndent,
                        child: TextField(
                          controller: controller,
                          enabled: isEnabled,
                          minLines: minLines,
                          maxLines: null,
                          keyboardType: TextInputType.multiline,
                          autocorrect: false,
                          enableSuggestions: false,
                          smartDashesType: SmartDashesType.disabled,
                          smartQuotesType: SmartQuotesType.disabled,
                          style: style,
                          strutStyle: strut,
                          cursorColor: colors.foreground,
                          decoration: InputDecoration.collapsed(
                            hintText: AppLocalizations.of(context)
                                .codeEditorLabel,
                            hintStyle: AppTypography.code(
                              AppColors.syntaxComment.foreground,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The gutter: one number per line of [controller]'s text.
class _LineNumbers extends StatelessWidget {
  const _LineNumbers({
    required this.controller,
    required this.style,
    required this.strut,
  });

  final TextEditingController controller;
  final TextStyle style;
  final StrutStyle strut;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.small),
        child: ListenableBuilder(
          listenable: controller,
          builder: (context, _) {
            final lineCount = '\n'.allMatches(controller.text).length + 1;
            return Text(
              [for (var line = 1; line <= lineCount; line++) '$line']
                  .join('\n'),
              textAlign: TextAlign.right,
              strutStyle: strut,
              style: style.copyWith(color: AppColors.syntaxComment.foreground),
            );
          },
        ),
      ),
    );
  }
}

/// Makes Tab insert an indent in [child] instead of moving focus.
class _IndentingField extends StatelessWidget {
  const _IndentingField({required this.onIndent, required this.child});

  final VoidCallback onIndent;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: const {
        SingleActivator(LogicalKeyboardKey.tab): _IndentIntent(),
      },
      child: Actions(
        actions: {
          _IndentIntent: CallbackAction<_IndentIntent>(
            onInvoke: (_) {
              onIndent();
              return null;
            },
          ),
        },
        child: child,
      ),
    );
  }
}

class _IndentIntent extends Intent {
  const _IndentIntent();
}
