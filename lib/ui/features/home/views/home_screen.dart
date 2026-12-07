import 'package:material_ui/material_ui.dart';

import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimens.dart';

/// Placeholder landing screen. Will get a ViewModel once it shows real
/// data (lesson progress, available languages).
class HomeScreen extends StatelessWidget {
  /// Creates the home screen.
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.grape, AppColors.ocean, AppColors.mint],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.large),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.appTitle,
                    textAlign: TextAlign.center,
                    style: textTheme.displaySmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  Text(
                    AppStrings.homeTagline,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: AppSpacing.xLarge),
                  const Wrap(
                    spacing: AppSpacing.small,
                    runSpacing: AppSpacing.small,
                    alignment: WrapAlignment.center,
                    children: [
                      Chip(
                        avatar: Icon(Icons.code, color: AppColors.ink),
                        label: Text(AppStrings.languageGo),
                        backgroundColor: AppColors.sunshine,
                      ),
                      Chip(
                        avatar: Icon(Icons.auto_awesome, color: AppColors.ink),
                        label: Text(AppStrings.comingSoon),
                        backgroundColor: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
