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

Every field except `id` can be translated.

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
