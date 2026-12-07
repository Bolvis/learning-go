# ADR-0016: Courses as importable JSON files

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Dawid Stasiak
- **Supersedes:** [ADR-0012](0012-lessons-as-data-and-language-packs.md)

## Context

ADR-0012 put lessons in bundled asset folders, so every new lesson meant a
new app release. In practice, the teacher (a sibling) writes lessons for
one specific learner, often the evening before, and wants to hand them over
without rebuilding the app. Lessons must still be data, not code, and the
UI must stay language-agnostic.

## Decision

- Learning content is packaged as a **course**: a single, self-contained
  **JSON file** (one course = one file) containing metadata and an ordered
  list of lessons. The format is specified in
  [docs/courses/README.md](../courses/README.md) and as a JSON Schema in
  [docs/courses/course.schema.json](../courses/course.schema.json).
- Courses are **imported at runtime** from a file the user picks, using the
  official **`file_selector`** package (all six platforms). Re-importing a
  course with the same `id` replaces the old version, so a teacher can fix
  and re-send a course.
- The file has a `schemaVersion` (currently `1`). The parser rejects
  unknown versions with a clear message, and ignores unknown keys (so
  `$schema` and future optional fields don't break older apps).
- Multi-line text (explanations, code) may be written either as one string
  or as an **array of lines**, because hand-writing code inside a single
  JSON string with `\n` escapes is painful.
- An example course (`assets/courses/go-basics.json`) is bundled with the
  app, so it can be added with one tap and used as a template.
- Parsing and validation live in the data layer
  (`data/models/course_parser.dart`), producing domain models
  (`domain/models/course.dart`). Invalid files produce a
  `CourseFormatException` with a human-readable message.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Bundled assets only (ADR-0012) | Simple, always available | New lessons need a new release |
| YAML files | Nicer to hand-write | Extra parser dependency, whitespace mistakes are hard for beginners to spot |
| Zip "course packs" with images | Rich content | Much more complex import, not needed yet |
| Download from a URL / backend | No file handling | Needs hosting and internet |
| **Single JSON file, imported via file picker** | Easy to write in any editor (with schema validation in VS Code), easy to send (chat, email, USB), one file = one course | No images yet; JSON is strict about commas |

## Consequences

- `assets/lessons/` is removed; content lives in course files.
- Bundled course files are validated by a test, like imported ones are at
  runtime.
- Images or attachments, if ever needed, will require a new ADR (likely a
  zip-based format with `schemaVersion: 2`).
