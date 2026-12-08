import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Colors source code by splitting it into keywords, types, function
/// names, strings, numbers and comments.
///
/// A small, forgiving tokenizer: it never fails, even on half-typed code,
/// which is what a beginner's editor shows most of the time.
class SyntaxHighlighter {
  const SyntaxHighlighter._({
    required this.isEnabled,
    this.keywords = const {},
    this.types = const {},
    this.constants = const {},
  });

  /// The highlighter for [programmingLanguage]; plain text for languages
  /// it does not know.
  factory SyntaxHighlighter.forLanguage(String programmingLanguage) =>
      switch (programmingLanguage) {
        'go' => go,
        _ => plain,
      };

  /// No highlighting.
  static const SyntaxHighlighter plain = SyntaxHighlighter._(isEnabled: false);

  /// Go.
  static const SyntaxHighlighter go = SyntaxHighlighter._(
    isEnabled: true,
    keywords: {
      'break', 'case', 'chan', 'const', 'continue', 'default', 'defer', //
      'else', 'fallthrough', 'for', 'func', 'go', 'goto', 'if', 'import',
      'interface', 'map', 'package', 'range', 'return', 'select', 'struct',
      'switch', 'type', 'var',
    },
    types: {
      'any', 'bool', 'byte', 'comparable', 'complex64', 'complex128', //
      'error', 'float32', 'float64', 'int', 'int8', 'int16', 'int32',
      'int64', 'rune', 'string', 'uint', 'uint8', 'uint16', 'uint32',
      'uint64', 'uintptr',
    },
    constants: {'true', 'false', 'nil', 'iota'},
  );

  /// Whether this highlighter colors anything.
  final bool isEnabled;

  /// Reserved words.
  final Set<String> keywords;

  /// Built-in type names.
  final Set<String> types;

  /// Built-in constants, colored like numbers.
  final Set<String> constants;

  static final RegExp _identifierStart = RegExp(r'[\p{L}_]', unicode: true);
  static final RegExp _identifierPart = RegExp(r'[\p{L}\p{N}_]', unicode: true);
  static final RegExp _digit = RegExp('[0-9]');
  static final RegExp _numberPart = RegExp('[0-9A-Za-z_.]');

  /// [code] as spans styled on top of [base].
  TextSpan highlight(String code, TextStyle? base) {
    if (!isEnabled) {
      return TextSpan(text: code, style: base);
    }
    final spans = <TextSpan>[];
    final plain = StringBuffer();
    void flushPlain() {
      if (plain.isNotEmpty) {
        spans.add(TextSpan(text: plain.toString()));
        plain.clear();
      }
    }

    void add(String text, TextStyle style) {
      flushPlain();
      spans.add(TextSpan(text: text, style: style));
    }

    final length = code.length;
    var index = 0;
    while (index < length) {
      final char = code[index];
      final int end;
      if (code.startsWith('//', index)) {
        end = _endOfLine(code, index);
        add(code.substring(index, end), _comment);
      } else if (code.startsWith('/*', index)) {
        final close = code.indexOf('*/', index + 2);
        end = close < 0 ? length : close + 2;
        add(code.substring(index, end), _comment);
      } else if (char == '"' || char == "'") {
        end = _endOfQuoted(code, index, char);
        add(code.substring(index, end), _string);
      } else if (char == '`') {
        final close = code.indexOf('`', index + 1);
        end = close < 0 ? length : close + 1;
        add(code.substring(index, end), _string);
      } else if (_digit.hasMatch(char)) {
        end = _endOf(code, index, _numberPart);
        add(code.substring(index, end), _number);
      } else if (_identifierStart.hasMatch(char)) {
        end = _endOf(code, index, _identifierPart);
        final word = code.substring(index, end);
        final style = switch (word) {
          _ when keywords.contains(word) => _keyword,
          _ when types.contains(word) => _type,
          _ when constants.contains(word) => _number,
          _ when _isCall(code, end) => _function,
          _ => null,
        };
        if (style == null) {
          plain.write(word);
        } else {
          add(word, style);
        }
      } else {
        end = index + 1;
        plain.write(char);
      }
      index = end;
    }
    flushPlain();
    return TextSpan(style: base, children: spans);
  }

  static int _endOfLine(String code, int start) {
    final newline = code.indexOf('\n', start);
    return newline < 0 ? code.length : newline;
  }

  /// End of a string or rune literal; an unclosed one ends at the line end.
  static int _endOfQuoted(String code, int start, String quote) {
    var index = start + 1;
    while (index < code.length) {
      final char = code[index];
      if (char == '\n') {
        return index;
      }
      if (char == r'\') {
        index += 2;
        continue;
      }
      if (char == quote) {
        return index + 1;
      }
      index++;
    }
    return code.length;
  }

  static int _endOf(String code, int start, RegExp part) {
    var index = start + 1;
    while (index < code.length && part.hasMatch(code[index])) {
      index++;
    }
    return index;
  }

  /// Whether the word ending at [end] is followed by `(`.
  static bool _isCall(String code, int end) {
    var index = end;
    while (index < code.length && code[index] == ' ') {
      index++;
    }
    return index < code.length && code[index] == '(';
  }

  static final TextStyle _keyword = TextStyle(
    color: AppColors.syntaxKeyword.foreground,
    fontWeight: FontWeight.w700,
  );
  static final TextStyle _type = TextStyle(
    color: AppColors.syntaxType.foreground,
  );
  static final TextStyle _function = TextStyle(
    color: AppColors.syntaxFunction.foreground,
  );
  static final TextStyle _string = TextStyle(
    color: AppColors.syntaxString.foreground,
  );
  static final TextStyle _number = TextStyle(
    color: AppColors.syntaxNumber.foreground,
  );
  static final TextStyle _comment = TextStyle(
    color: AppColors.syntaxComment.foreground,
    fontStyle: FontStyle.italic,
  );
}
