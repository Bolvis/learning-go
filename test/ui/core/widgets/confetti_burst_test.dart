import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/ui/core/widgets/confetti_burst.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../testing/test_app.dart';

void main() {
  final confetti = find.byKey(ConfettiBurst.confettiKey);

  testWidgets('rains confetti once, then only shows the child', (tester) async {
    await tester.pumpWidget(testApp(const ConfettiBurst(child: Text('Yay'))));

    expect(find.text('Yay'), findsOneWidget);
    expect(confetti, findsOneWidget);

    await tester.pump(ConfettiBurst.duration ~/ 2);
    expect(confetti, findsOneWidget);

    await tester.pumpAndSettle();
    expect(confetti, findsNothing);
    expect(find.text('Yay'), findsOneWidget);
  });

  testWidgets('lets taps through the confetti', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      testApp(
        ConfettiBurst(
          child: TextButton(onPressed: () => taps++, child: const Text('Tap')),
        ),
      ),
    );

    await tester.tap(find.text('Tap'));
    expect(taps, 1);
  });

  testWidgets('throws no confetti when motion is reduced', (tester) async {
    await tester.pumpWidget(
      testApp(
        const MediaQuery(
          data: MediaQueryData(disableAnimations: true),
          child: ConfettiBurst(child: Text('Yay')),
        ),
      ),
    );

    expect(find.text('Yay'), findsOneWidget);
    expect(confetti, findsNothing);
  });
}
