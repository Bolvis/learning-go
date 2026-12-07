import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'config/dependencies.dart';
import 'routing/router.dart';

/// Application entry point.
///
/// Keep this file tiny: dependency wiring belongs in `lib/config/`,
/// app-level widgets in `lib/app.dart`.
void main() {
  runApp(
    MultiProvider(
      providers: providers,
      child: LearningGoApp(router: createRouter()),
    ),
  );
}
