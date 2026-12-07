import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/ui/core/theme/app_typography.dart';
import 'package:learning_go/ui/core/widgets/course_text.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../testing/test_app.dart';

void main() {
  List<InlineSpan> spansOf(WidgetTester tester) {
    final text = tester.widget<Text>(find.byType(Text));
    return (text.textSpan! as TextSpan).children!;
  }

  bool isCode(InlineSpan span) =>
      (span as TextSpan).style?.fontFamily == AppTypography.codeFontFamily;

  testWidgets('shows backtick parts as code', (tester) async {
    await tester.pumpWidget(testApp(const CourseText('Use `fmt.Println` now')));

    final spans = spansOf(tester);
    expect(spans.map(isCode), [false, true, false]);
    expect((spans[1] as TextSpan).text, contains('fmt.Println'));
  });

  testWidgets('keeps an unmatched backtick as text', (tester) async {
    await tester.pumpWidget(testApp(const CourseText('a `b')));

    final spans = spansOf(tester);
    expect(spans.any(isCode), isFalse);
    expect((spans.last as TextSpan).text, '`b');
  });
}
