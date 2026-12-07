import 'package:material_ui/material_ui.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';

/// Colorful welcome banner at the top of the home screen.
class HeroHeader extends StatelessWidget {
  /// Creates the header.
  const HeroHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final strings = AppLocalizations.of(context);
    const foreground = AppColors.onHeroGradient;

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.heroGradient,
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppRadii.large),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.large,
            AppSpacing.large,
            AppSpacing.large,
            AppSpacing.xLarge,
          ),
          child: Column(
            children: [
              Text(
                strings.appTitle,
                textAlign: TextAlign.center,
                style: textTheme.displaySmall?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: AppSpacing.small),
              Text(
                strings.homeTagline,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: AppSpacing.medium),
              Wrap(
                spacing: AppSpacing.small,
                runSpacing: AppSpacing.small,
                alignment: WrapAlignment.center,
                children: [
                  Chip(
                    avatar: Icon(
                      Icons.code,
                      color: AppColors.sunshinePair.foreground,
                    ),
                    label: Text(strings.languageGo),
                    labelStyle: TextStyle(
                      color: AppColors.sunshinePair.foreground,
                    ),
                    backgroundColor: AppColors.sunshinePair.background,
                    side: BorderSide.none,
                  ),
                  Chip(
                    avatar: Icon(
                      Icons.auto_awesome,
                      color: AppColors.cloudPair.foreground,
                    ),
                    label: Text(strings.comingSoon),
                    labelStyle: TextStyle(
                      color: AppColors.cloudPair.foreground,
                    ),
                    backgroundColor: AppColors.cloudPair.background,
                    side: BorderSide.none,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
