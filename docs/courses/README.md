# Writing a course

A **course** is one JSON file containing a few lessons. Write it in any
text editor, send it to the learner (chat, e-mail, USB stick…), and they
import it in the app with **Import course**. The app keeps it, even after
a restart. See [ADR-0016](../adr/0016-courses-as-importable-json-files.md)
for why it works this way.

The quickest start: copy the example course,
[`assets/courses/go-basics.json`](../../assets/courses/go-basics.json),
and change it.

## A minimal course

```json
{
  "$schema": "https://raw.githubusercontent.com/Bolvis/learning-go/main/docs/courses/course.schema.json",
  "schemaVersion": 1,
  "id": "go-basics",
  "title": "Go basics",
  "programmingLanguage": "go",
  "lessons": [
    {
      "id": "hello-world",
      "title": "Hello, world!",
      "explanation": "Every Go program starts in the `main` function.",
      "task": "Print `Hello, world!` on the screen.",
      "starterCode": [
        "package main",
        "",
        "import \"fmt\"",
        "",
        "func main() {",
        "\t// Your code here",
        "}"
      ],
      "hints": ["Use `fmt.Println`."],
      "solution": [
        "package main",
        "",
        "import \"fmt\"",
        "",
        "func main() {",
        "\tfmt.Println(\"Hello, world!\")",
        "}"
      ],
      "exampleRun": ["Hello, world!"]
    }
  ]
}
```

## Course fields

| Field | Required | What it is |
| ----- | -------- | ---------- |
| `schemaVersion` | yes | Always `1` for now. |
| `id` | yes | Lowercase letters, digits and dashes, e.g. `go-basics`. **Importing a file with the same `id` replaces the old course**, so you can fix a course and send it again. |
| `languages` | no | Languages the course is fully translated into, preferred first, e.g. `["pl", "en", "ru"]`. See [Translating a course](#translating-a-course). |
| `title` | yes | Text (translatable) shown on the course card. |
| `programmingLanguage` | yes | e.g. `go`. |
| `description` | no | Text (translatable) shown on the course card. |
| `author` | no | Your name. |
| `lessons` | yes | At least one lesson, in order. |
| `$schema` | no | Lets editors check the file (see below); the app ignores it. |

## Lesson fields

Every field except `id` and `checks` can be translated (inside `checks`,
both fields can).

| Field | Required | What it is |
| ----- | -------- | ---------- |
| `id` | yes | Unique within the course; lowercase letters, digits, dashes. |
| `title` | yes | Lesson title. |
| `explanation` | yes | Text: what the learner needs to know. |
| `task` | yes | Text: what the learner should do. |
| `starterCode` | no | Text: the code the learner starts from. |
| `hints` | no | List of hints; the learner reveals them one at a time. |
| `solution` | no | Text: an example solution, hidden until requested. |
| `exampleRun` | no | What a correct run looks like, one terminal line per item. Lines starting with `> ` are what the learner **types**: `["What is your name?", "> Ala", "Hi Ala!"]`. |
| `checks` | no | Cases the learner's program is checked against; see [Checking the learner's program](#checking-the-learners-program). |

## Checking the learner's program

With `checks`, the lesson gets a **Check** button. The app runs the
learner's program once per check, types the check's `input` into it,
and compares what it prints with `expectedOutput`. The learner sees
"Well done!" when every check passes, or which check failed, with what
was typed, what the program should print and what it printed.

```json
"checks": [
  {
    "input": ["Ala", "10"],
    "expectedOutput": [
      "What is your name?",
      "Hi Ala!",
      "And how old are you?",
      "Together you are 35 years old!"
    ]
  },
  {
    "input": ["Bob", "12"],
    "expectedOutput": ["What is your name?", "Hi Bob!", "And how old are you?", "Together you are 37 years old!"]
  }
]
```

| Field | Required | What it is |
| ----- | -------- | ---------- |
| `input` | no | Text: what is typed into the program, one answer per line. |
| `expectedOutput` | yes | Text: everything a correct program prints. |

- Both fields are texts: a string, an array of lines, or a translation
  object, like everywhere else.
- `expectedOutput` is **everything the program prints**, prompts
  included, but **not** what is typed (unlike `exampleRun`, no `> `
  lines).
- The comparison ignores spaces at the end of lines, blank lines at the
  end and Windows line endings. Everything else counts, including
  capital letters and spaces inside a line. The program must also end
  without an error.
- So the task must say **exactly** what to print, for example by
  showing it in backticks or saying "exactly as in the example run".
- Add **two or more checks with different input**, so that a program
  printing the one answer from the task doesn't pass.
- Don't check what an "extra challenge" changes. For example, if the
  learner may add `*` to a calculator, check an invalid sign with `?`,
  not with `*`.

See [ADR-0021](../adr/0021-check-output-against-expected-output.md) for
the reasoning.

## Writing text

- **Text** fields accept a single string or an **array of lines**.
  Arrays are much easier for code: one line per item, `\t` for a tab.
  An empty string `""` makes an empty line (a new paragraph).
- Wrap code inside sentences in **backticks** to show it as code:
  ``"Use `fmt.Println` to print."``.
- Inside JSON strings, write `\"` for a quote and `\\n` to show `\n`
  literally (for example in `Printf` explanations).

## Translating a course

Any translatable field can hold a **translation object** instead of its
usual value: language codes as keys, the usual value for each language.

```json
"title": { "pl": "Cześć, świecie!", "en": "Hello, world!", "ru": "Привет, мир!" },
"hints": {
  "pl": ["Użyj `fmt.Println`."],
  "en": ["Use `fmt.Println`."],
  "ru": ["Используй `fmt.Println`."]
}
```

- Translate the **code** too (`starterCode`, `solution`, `exampleRun`):
  comments, printed text and even variable names are language.
- Add `"languages": ["pl", "en", "ru"]` at the top. The app then **checks
  that every translated field has every listed language** and refuses an
  incomplete file, so the learner never sees half-translated screens.
- Fields that are the same in every language (for example code without
  comments) can stay a plain value.
- The app shows the course in the app's language if the course has it,
  otherwise in the first language of `languages`.

The example course,
[`assets/courses/go-basics.json`](../../assets/courses/go-basics.json),
is fully translated into Polish, English and Russian. See
[ADR-0020](../adr/0020-multilingual-course-files.md) for the reasoning.

## Checking a file before sending it

The app explains what's wrong if a file is invalid (in the learner's
language), but it's nicer to catch mistakes first. With the `$schema` line
at the top, VS Code and most editors underline missing fields and typos
as you type. The schema is [course.schema.json](course.schema.json).

Common mistakes: a missing comma between items, a trailing comma after
the last item, or an unescaped `"` inside a string.
