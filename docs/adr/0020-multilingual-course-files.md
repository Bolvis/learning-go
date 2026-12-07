# ADR-0020: Multilingual course files

- **Status:** Accepted
- **Date:** 2026-12-08
- **Deciders:** Dawid Stasiak
- **Amends:** [ADR-0016](0016-courses-as-importable-json-files.md) (course format) and the "out of scope" note of [ADR-0019](0019-every-text-in-english-polish-and-russian.md)

## Context

The app's own text follows the device language (ADR-0019), but course
content was single-language. On an English computer the Polish example
course appeared inside English buttons and headings ("Your task",
"Show a hint"), so one screen mixed two languages. That is confusing for
a young learner, and it also makes the example course useless for
English- and Russian-speaking learners.

## Decision

- **Every content field of a course can be translated.** Instead of its
  usual value, a field may hold a *translation object* whose keys are
  language codes and whose values are the usual value:
  `"title": {"pl": "Podstawy Go", "en": "Go basics", "ru": "Основы Go"}`.
  This applies to `title` and `description`, and in lessons to `title`,
  `explanation`, `task`, `starterCode`, `hints`, `solution` and
  `exampleRun`. Code is translatable too, because its comments and
  printed text are language too. Ids, `author`, `schemaVersion` and
  `programmingLanguage` are not translatable.
- A course may declare `"languages": ["pl", "en", "ru"]`. Then **every
  translation object must contain every listed language**, and the parser
  rejects incomplete files with `missingTranslation`, so a published
  course cannot show half-translated screens. Plain (untranslated)
  values stay allowed for language-neutral content.
- **Choosing the language:** the course is shown in the app's language
  if the course has it, otherwise in the first of its `languages`. Per
  field the fallbacks are: chosen language → untranslated value →
  English → any available translation.
- If that language differs from the app's (the course lacks the app's
  language), the **course and lesson screens switch their own buttons and
  headings to the course's language**, when the app supports it. A screen
  therefore never mixes two languages.
- Plain single-language files stay valid, so `schemaVersion` stays `1`.
  No version of the app had been released yet, so no installed app can
  meet a translation object it can't read.
- Domain models hold all translations (`Localized<T>`). Views choose the
  language at build time, so a language change applies immediately,
  without re-importing.
- The bundled example course is provided in Polish, English and Russian.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Course screens use the course's language for buttons too | Tiny change | Buttons and headings switch language between screens; one course still serves one language |
| One file per language | Simple files | Ids and structure duplicated and drift apart; the learner sees three copies of a course |
| Language picker only | Easy | Mixing remains whenever the course language differs |
| **Translation objects per field + declared `languages`** | One file serves every learner; completeness is checked; plain files still work | More writing for authors who want several languages |

## Consequences

- Authors who teach in one language change nothing.
- The course format guide and JSON Schema document translation objects.
- New import error `missingTranslation`, shown localized like the others.
