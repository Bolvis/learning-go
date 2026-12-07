import 'package:learning_go/domain/models/course.dart';
import 'package:learning_go/domain/models/lesson.dart';
import 'package:learning_go/domain/models/terminal_line.dart';

/// A small valid course file, using both string and line-array text.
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
      "exampleRun": ["What is your name?", "> Ala", "Hi Ala!"]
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

/// A course with three lessons; the middle one has hints and a solution.
const Course testCourse = Course(
  id: 'test-course',
  title: 'Test course',
  description: 'A course for tests.',
  programmingLanguage: 'go',
  author: 'Tester',
  lessons: [
    Lesson(
      id: 'one',
      title: 'Lesson one',
      explanation: 'First explanation.',
      task: 'First task.',
      starterCode: '',
      hints: [],
      solution: '',
      exampleRun: [],
    ),
    Lesson(
      id: 'two',
      title: 'Lesson two',
      explanation: 'Second explanation.',
      task: 'Second task.',
      starterCode: 'package main',
      hints: ['Hint one', 'Hint two'],
      solution: 'func main() {}',
      exampleRun: [
        TerminalLine(text: 'Name?', isInput: false),
        TerminalLine(text: 'Ala', isInput: true),
      ],
    ),
    Lesson(
      id: 'three',
      title: 'Lesson three',
      explanation: 'Third explanation.',
      task: 'Third task.',
      starterCode: '',
      hints: [],
      solution: '',
      exampleRun: [],
    ),
  ],
);
