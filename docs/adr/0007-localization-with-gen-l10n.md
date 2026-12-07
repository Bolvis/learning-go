# ADR-0007: Localization with gen-l10n

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

Learners (especially younger ones) learn best in their native language.
Programming keywords stay English, but explanations, hints and UI text
should be translatable. Retrofitting localization later means touching
every widget.

## Decision

- We will use Flutter's built-in **`gen-l10n`** (`flutter_localizations`
  + `intl`, ARB files in `lib/l10n/`), English (`app_en.arb`) as the
  template language.
- **No user-facing string literals in widgets.** Until gen-l10n is set
  up, all strings live in `lib/ui/core/strings.dart` (`AppStrings`), so
  the move to ARB files is mechanical.
- Lesson *content* is localized separately, in the lesson files
  (see ADR-0012), not in ARB files.

Setting up gen-l10n (with the then-current Flutter stable's
recommended configuration) is the next infrastructure task.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| easy_localization | Simple runtime JSON | Not type-safe, third-party |
| slang | Type-safe, nice API | Third-party code generation |
| **gen-l10n** | Official, type-safe, no extra dependency besides SDK packages | ARB format is verbose |

## Consequences

- Adding a language means adding one ARB file plus translated lesson files.
- Reviewers reject hard-coded UI strings.
