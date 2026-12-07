import 'package:material_ui/material_ui.dart';

import 'ui/core/strings.dart';
import 'ui/core/theme/app_theme.dart';
import 'ui/features/home/views/home_screen.dart';

/// Root widget: wires theme and the first screen together.
class LearningGoApp extends StatelessWidget {
  /// Creates the root application widget.
  const LearningGoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      home: const HomeScreen(),
    );
  }
}
