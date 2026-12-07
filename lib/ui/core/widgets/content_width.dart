import 'package:material_ui/material_ui.dart';

import '../theme/app_dimens.dart';

/// Centers [child] and limits its width to [AppLayout.contentMaxWidth].
class ContentWidth extends StatelessWidget {
  /// Creates the wrapper.
  const ContentWidth({required this.child, super.key});

  /// The content.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppLayout.contentMaxWidth),
        child: child,
      ),
    );
  }
}
