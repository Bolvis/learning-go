# ADR-0019: Every user-facing text in English, Polish and Russian

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Dawid Stasiak

## Context

[ADR-0007](0007-localization-with-gen-l10n.md) chose gen-l10n with English
as the template but did not say which languages we ship or what happens
when a translation is missing. gen-l10n silently falls back to the
template language for a missing message. A learner who doesn't read
English well would then hit English text in the middle of a Polish or
Russian screen, and nobody would notice until much later.

The people who use and build the app speak English, Polish and Russian.
All three must work from day one, and adding a string must not break a
language.

## Decision

- The app ships in **English (`en`)**, **Polish (`pl`)** and
  **Russian (`ru`)**. English stays the gen-l10n template
  (`lib/l10n/app_en.arb`). It is also the fallback for unsupported device
  languages, because it is the first entry in `supportedLocales`.
- **Every user-facing text is added in all three languages in the same
  change.** Each key in `app_en.arb` must exist, with a non-empty value,
  in `app_pl.arb` and `app_ru.arb`. This covers UI labels, buttons, error
  messages shown to the user, empty states, tooltips, semantics
  (screen-reader) labels and the app title.
- No placeholder or copy-pasted English text in `app_pl.arb` or
  `app_ru.arb`. Write a real translation. If unsure, write your best
  translation and ask for review in the pull request. Names that stay the
  same in every language (for example the programming language "Go") are
  the one exception.
- Every message in `app_en.arb` has an `@key` entry with a `description`
  so translators know the context.
- Counts use ICU `plural` with the forms each language needs. Polish and
  Russian need `one`, `few`, `many` and `other`. Do not build sentences by
  concatenating strings.
- The data and domain layers never produce display text. They return
  typed errors or values, and the UI maps them to localized strings.
- The rule is enforced by a test (`test/l10n/arb_files_test.dart`) that
  fails when a key is missing, extra or empty in any language.
- **Out of scope:** the content of courses ([ADR-0016](0016-courses-as-importable-json-files.md)).
  Courses are written by a teacher for a learner in the language they
  share. Localizing course files would need a schema change and a new ADR.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| English only, translate later | Fastest to build | Retrofitting means reviewing every screen; learners hit English text |
| Allow missing translations (gen-l10n fallback) | No friction when adding strings | Mixed-language screens nobody notices |
| **All three languages in every change, enforced by a test** | Always complete, problems caught in CI | Each new string costs a little more work |

## Consequences

- Adding a string means editing three ARB files. A pull request that
  touches only `app_en.arb` fails CI.
- Reviewers check that the Polish and Russian texts are real translations
  and fit the layout (Russian and Polish strings are often longer than
  English, so layouts must not rely on short text).
- Adding a fourth language means adding one ARB file and adding its
  locale to the list in the test. Removing a language needs a new ADR.
