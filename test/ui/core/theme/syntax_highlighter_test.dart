import 'package:flutter_test/flutter_test.dart';
import 'package:learning_go/ui/core/theme/app_colors.dart';
import 'package:learning_go/ui/core/theme/syntax_highlighter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const base = TextStyle(color: AppColors.cloud);

  /// The color of each non-plain piece of [code], in order.
  List<(String, Color?)> colored(String code, {String language = 'go'}) {
    final span = SyntaxHighlighter.forLanguage(language).highlight(code, base);
    return [
      for (final child in span.children ?? const <InlineSpan>[])
        if (child is TextSpan && child.style != null)
          (child.text ?? '', child.style?.color),
    ];
  }

  test('keeps the text unchanged', () {
    const code = 'package main\n\nfunc main() {\n    x := "hi" // c\n}\n';

    final span = SyntaxHighlighter.go.highlight(code, base);

    expect(span.toPlainText(), code);
    expect(span.style, base);
  });

  test('colors keywords, types, calls, strings, numbers and comments', () {
    expect(colored('func f(n int) { fmt.Println("hi", 42, true) } // ok'), [
      ('func', AppColors.syntaxKeyword.foreground),
      ('f', AppColors.syntaxFunction.foreground),
      ('int', AppColors.syntaxType.foreground),
      ('Println', AppColors.syntaxFunction.foreground),
      ('"hi"', AppColors.syntaxString.foreground),
      ('42', AppColors.syntaxNumber.foreground),
      ('true', AppColors.syntaxNumber.foreground),
      ('// ok', AppColors.syntaxComment.foreground),
    ]);
  });

  test('handles escapes, raw strings, runes and block comments', () {
    expect(
      colored(
        r'"a\"b" `raw` '
        "'x' /* c */",
      ),
      [
        (r'"a\"b"', AppColors.syntaxString.foreground),
        ('`raw`', AppColors.syntaxString.foreground),
        ("'x'", AppColors.syntaxString.foreground),
        ('/* c */', AppColors.syntaxComment.foreground),
      ],
    );
  });

  test('ends an unclosed string at the end of the line', () {
    expect(colored('x := "oops\nfunc'), [
      ('"oops', AppColors.syntaxString.foreground),
      ('func', AppColors.syntaxKeyword.foreground),
    ]);
  });

  test('treats non-English names as names, not keywords', () {
    expect(colored('имя := imię'), isEmpty);
    expect(colored('powitaj()'), [
      ('powitaj', AppColors.syntaxFunction.foreground),
    ]);
  });

  test('leaves unknown languages plain', () {
    final span = SyntaxHighlighter.forLanguage('cobol')
        .highlight('func x', base);

    expect(span.children, isNull);
    expect(span.text, 'func x');
  });
}
