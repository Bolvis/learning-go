import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/app.dart';
import 'package:learning_go/ui/core/strings.dart';

void main() {
  testWidgets('home screen greets the learner', (tester) async {
    await tester.pumpWidget(const LearningGoApp());

    expect(find.text(AppStrings.appTitle), findsOneWidget);
    expect(find.text(AppStrings.languageGo), findsOneWidget);
  });
}
