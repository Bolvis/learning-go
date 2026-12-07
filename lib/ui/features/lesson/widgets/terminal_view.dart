import 'package:material_ui/material_ui.dart';

import '../../../../domain/models/terminal_line.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';
import '../../../core/theme/app_typography.dart';

/// A terminal transcript; lines the user types are highlighted.
class TerminalView extends StatelessWidget {
  /// Creates the view.
  const TerminalView({required this.lines, super.key});

  /// The transcript.
  final List<TerminalLine> lines;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.code.background,
        borderRadius: BorderRadius.circular(AppRadii.small),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.medium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final line in lines)
              if (line.isInput)
                Semantics(
                  label: strings.terminalInput(line.text),
                  excludeSemantics: true,
                  child: Text(
                    '› ${line.text}',
                    style: AppTypography.code(AppColors.codeInput.foreground)
                        .copyWith(fontWeight: FontWeight.w700),
                  ),
                )
              else
                Text(
                  line.text,
                  style: AppTypography.code(AppColors.code.foreground),
                ),
          ],
        ),
      ),
    );
  }
}
