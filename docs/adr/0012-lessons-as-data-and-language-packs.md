# ADR-0012: Lessons as data, organized in language packs

- **Status:** Superseded by [ADR-0016](0016-courses-as-importable-json-files.md)
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

The app starts with Go but should support other programming languages
later. Lessons will be written and fixed far more often than the app's
code changes. If lessons are hard-coded in Dart, every typo fix means a
code change, and a second language means copying screens.

## Decision

- Lessons are **data, not code**. They live in `assets/lessons/<language>/`
  as structured files (one manifest per language listing chapters, one
  file per lesson with: title, explanation (Markdown), starter code,
  hints, expected-output checks, accent color index).
- A **language pack** = the lesson folder + metadata (display name, file
  extension, syntax-highlighting grammar, which code runner to use).
  The UI is language-agnostic: it never contains `if (language == 'go')`.
- Lesson files are parsed in the data layer
  (`data/services/lesson_asset_service.dart` → `data/models/` →
  `LessonRepository` → `domain/models/Lesson`).
- The exact file format (JSON vs. YAML) and schema are defined when the
  first lesson is implemented, versioned with a `schemaVersion` field,
  and documented in `assets/lessons/README.md`.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Lessons in Dart code | Type-checked | Non-programmers can't edit, every language duplicates code |
| Remote CMS | Update without releases | Needs a backend and internet, overkill now |
| **Bundled asset files per language** | Simple, offline, easy to review in PRs, can later be fetched remotely through the same repository interface | Needs a schema and validation |

## Consequences

- Adding a language = new folder + runner implementation, no new screens.
- A test validates every bundled lesson file against the schema.
