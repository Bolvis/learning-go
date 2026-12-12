import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/domain/models/lesson.dart';
import 'package:learning_go/domain/models/localized.dart';
import 'package:learning_go/domain/models/output_check.dart';
import 'package:learning_go/domain/models/terminal_line.dart';

/// A small valid single-language course file, using both string and
/// line-array text.
const String validCourseJson = '''
{
  "\$schema": "ignored",
  "schemaVersion": 1,
  "id": "test-course",
  "title": "Test course",
  "description": ["Line one", "Line two"],
  "programmingLanguage": "go",
  "lessons": [
    {
      "id": "first",
      "title": "First lesson",
      "explanation": "Explained.",
      "task": ["Do this.", "Then that."],
      "starterCode": ["package main", "", "func main() {", "\\t// TODO", "}"],
      "hints": ["Hint A", "Hint B"],
      "solution": "package main",
      "exampleRun": ["What is your name?", "> Ala", "Hi Ala!"],
      "checks": [
        {"input": "Ala", "expectedOutput": ["What is your name?", "Hi Ala!"]},
        {"expectedOutput": "Hi!"}
      ]
    },
    {
      "id": "second",
      "title": "Second lesson",
      "explanation": "More.",
      "task": "Do more."
    }
  ]
}
''';

/// A course file translated into Polish and English.
const String multilingualCourseJson = '''
{
  "schemaVersion": 1,
  "id": "bilingual",
  "languages": ["pl", "en"],
  "title": {"pl": "Kurs", "en": "Course"},
  "programmingLanguage": "go",
  "lessons": [
    {
      "id": "hello",
      "title": {"pl": "Cześć", "en": "Hello"},
      "explanation": {"pl": ["Wyjaśnienie."], "en": "Explanation."},
      "task": {"pl": "Zadanie.", "en": "Task."},
      "starterCode": "package main",
      "hints": {"pl": ["Podpowiedź"], "en": ["Hint", "Second hint"]},
      "exampleRun": {"pl": ["Imię?", "> Ala"], "en": ["Name?", "> Alice"]},
      "checks": [
        {
          "input": {"pl": "Ala", "en": "Alice"},
          "expectedOutput": {"pl": ["Imię?", "Cześć Ala!"], "en": "Hi Alice!"}
        }
      ]
    }
  ]
}
''';

/// A course with three lessons; the middle one has hints and a solution.
const Course testCourse = Course(
  id: 'test-course',
  title: Localized({'': 'Test course'}),
  description: Localized({'': 'A course for tests.'}),
  programmingLanguage: 'go',
  author: 'Tester',
  languages: [],
  lessons: [
    Lesson(
      id: 'one',
      title: Localized({'': 'Lesson one'}),
      explanation: Localized({'': 'First explanation.'}),
      task: Localized({'': 'First task.'}),
      starterCode: Localized({'': ''}),
      hints: Localized({'': []}),
      solution: Localized({'': ''}),
      exampleRun: Localized({'': []}),
    ),
    Lesson(
      id: 'two',
      title: Localized({'': 'Lesson two'}),
      explanation: Localized({'': 'Second explanation.'}),
      task: Localized({'': 'Second task.'}),
      starterCode: Localized({'': 'package main'}),
      hints: Localized({
        '': ['Hint one', 'Hint two'],
      }),
      solution: Localized({'': 'func main() {}'}),
      exampleRun: Localized({
        '': [
          TerminalLine(text: 'Name?', isInput: false),
          TerminalLine(text: 'Ala', isInput: true),
        ],
      }),
      checks: [
        OutputCheck(
          input: Localized({'': 'Ala'}),
          expectedOutput: Localized({'': 'Name?\nHi Ala!'}),
        ),
        OutputCheck(
          input: Localized({'': 'Bob'}),
          expectedOutput: Localized({'': 'Name?\nHi Bob!'}),
        ),
      ],
    ),
    Lesson(
      id: 'three',
      title: Localized({'': 'Lesson three'}),
      explanation: Localized({'': 'Third explanation.'}),
      task: Localized({'': 'Third task.'}),
      starterCode: Localized({'': ''}),
      hints: Localized({'': []}),
      solution: Localized({'': ''}),
      exampleRun: Localized({'': []}),
    ),
  ],
);

/// A one-lesson course in Polish and Russian (no English), to test that
/// every screen shows exactly one language.
const Course polishRussianCourse = Course(
  id: 'pl-ru',
  title: Localized({'pl': 'Kurs polski', 'ru': 'Русский курс'}),
  description: Localized({'pl': 'Opis', 'ru': 'Описание'}),
  programmingLanguage: 'go',
  author: '',
  languages: ['pl', 'ru'],
  lessons: [
    Lesson(
      id: 'only',
      title: Localized({'pl': 'Lekcja', 'ru': 'Урок'}),
      explanation: Localized({'pl': 'Wyjaśnienie', 'ru': 'Объяснение'}),
      task: Localized({'pl': 'Zadanie', 'ru': 'Задание'}),
      starterCode: Localized({'': ''}),
      hints: Localized({
        'pl': ['Podpowiedź'],
        'ru': ['Подсказка'],
      }),
      solution: Localized({'': ''}),
      exampleRun: Localized({'': []}),
    ),
  ],
);
