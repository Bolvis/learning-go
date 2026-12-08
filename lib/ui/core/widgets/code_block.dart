import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimens.dart';
import '../theme/app_typography.dart';
import '../theme/syntax_highlighter.dart';

/// Read-only, selectable, syntax-highlighted code with a copy button.
class CodeBlock extends StatelessWidget {
  /// Creates the block for [code] written in [programmingLanguage].
  const CodeBlock({
    required this.code,
    this.programmingLanguage = '',
    super.key,
  });

  /// The code shown.
  final String code;

  /// Language of the code, for syntax highlighting; empty for none.
  final String programmingLanguage;

  Future<void> _copy(BuildContext context) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).codeCopied)),
    );
  }

  @override
  Widget build(BuildContext context) {
    const colors = AppColors.code;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(AppRadii.small),
      ),
      child: Stack(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.medium,
              AppSpacing.medium,
              AppSpacing.xLarge + AppSpacing.large,
              AppSpacing.medium,
            ),
            // Tabs are shown as four spaces so Go code lines up nicely.
            child: SelectableText.rich(
              SyntaxHighlighter.forLanguage(programmingLanguage).highlight(
                code.replaceAll('\t', '    '),
                AppTypography.code(colors.foreground),
              ),
            ),
          ),
          Positioned(
            top: AppSpacing.xSmall,
            right: AppSpacing.xSmall,
            child: IconButton(
              onPressed: () => _copy(context),
              tooltip: AppLocalizations.of(context).copyCode,
              color: colors.foreground,
              icon: const Icon(Icons.copy_rounded),
            ),
          ),
        ],
      ),
    );
  }
}
