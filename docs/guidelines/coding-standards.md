# Coding standards

Baseline: [Effective Dart](https://dart.dev/effective-dart) plus the lint
set in `analysis_options.yaml`. Anything the analyzer enforces is not
repeated here.

## General

- Format with `dart format` (80 columns). Never hand-format.
- Use `final` for locals and fields by default; `var` only when reassigned.
  `const` wherever possible.
- No `dynamic`. Parse JSON into typed models immediately in the data layer.
- No `!` (null assertion) unless the invariant is proven nearby; prefer
  pattern matching (`if (x case final value?)`) or early returns.
- Use Dart 3 features: `sealed` classes, `switch` expressions with
  exhaustive patterns, records for small multi-value returns.
- Avoid abbreviations in names: `lessonRepository`, not `lr` or `lessonRepo`.
- Comments explain **why**, not what. Public classes get a `///` doc
  comment stating their responsibility.
- No `print`; use `dart:developer` `log()` (later a logging service).
- No commented-out code and no `TODO` without an issue link.

## Async

- Never ignore a `Future` (`unawaited_futures`, `discarded_futures` are on).
  When fire-and-forget is intended, wrap it in `unawaited(...)` and say why.
- After an `await` in a widget, check `context.mounted` before using
  `context`.
- Cancel `StreamSubscription`s and dispose controllers in `dispose()`.

## Errors

- Services/repositories return `Result<T>` (ADR-0005). No `try/catch` in
  ViewModels or widgets.
- Catch specific exceptions (`on SocketException`), never a bare `catch (e)`
  without rethrowing or converting.

## Widgets

- Import Material from `package:material_ui/material_ui.dart`; the
  `package:flutter/material.dart` library is deprecated (ADR-0011).
- Prefer `StatelessWidget`. Use `StatefulWidget` only for local UI state
  (animation controllers, text controllers, focus).
- **Extract widgets into classes, not helper methods** (`Widget _buildX()`
  is not allowed): classes get their own rebuild boundary and `const`.
- Keep `build` methods short (~60 lines). Split when longer.
- Use `const` constructors and pass `super.key`.
- Views get their ViewModel through the constructor and rebuild with
  `ListenableBuilder`.
- No business logic in widgets: no parsing, no repository calls, no
  `if (language == 'go')`.
- No raw colors, sizes or strings: use `Theme.of(context)`, `AppColors`,
  `AppSpacing`, `AppRadii` and `AppLocalizations.of(context)`.
- Every new text goes into `lib/l10n/app_en.arb` (with a `description`),
  `app_pl.arb` **and** `app_ru.arb` in the same change (ADR-0019). Use
  ICU `plural`/`select` instead of concatenating strings. Then run
  `flutter pub get` to regenerate `lib/l10n/generated/` (git-ignored).
- Lay out for every screen size: use `LayoutBuilder` / `MediaQuery.sizeOf`
  breakpoints, never assume a phone.

## Naming

| Kind | Style | Example |
| ---- | ----- | ------- |
| Files, folders | `snake_case` | `lesson_view_model.dart` |
| Classes, enums, typedefs, extensions | `UpperCamelCase` | `LessonViewModel` |
| Members, variables, constants | `lowerCamelCase` | `maxHints` |
| Private | leading `_` | `_lessonRepository` |
| Booleans | read as a question | `isLoading`, `hasError`, `canRun` |
