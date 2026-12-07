# Agent instructions

You are working on **Learning Go**, a colorful, cross-platform Flutter app
that helps beginners learn Go (and later other languages). These rules are
mandatory. Read the linked guideline before working in its area.

## Before you change anything

- Read [docs/guidelines/README.md](docs/guidelines/README.md) and the
  guideline(s) for the area you touch.
- Check [docs/adr/README.md](docs/adr/README.md). **Do not contradict an
  accepted ADR.** If a task requires a new architecture decision (new
  dependency that shapes code, new folder, new pattern, lint change),
  write a new ADR from [docs/adr/template.md](docs/adr/template.md) with
  status *Proposed* and ask the user before implementing it.

## Architecture in one screen (ADR-0003/0004/0005)

- Layers: `ui` (View + `ChangeNotifier` ViewModel) → optional `domain`
  (use cases, models) → `data` (repositories, services). Imports go
  downwards only.
- Views get their ViewModel via the constructor and rebuild with
  `ListenableBuilder`. ViewModels get repositories via the constructor.
- Repositories are abstract classes; services wrap one external source.
  Both return `Result<T>` (`lib/utils/result.dart`): no throwing for
  expected failures, no try/catch in ViewModels or views.
- `provider` is for dependency injection only, wired in
  `lib/config/dependencies.dart`.
- Learning content is **courses**: JSON files imported at runtime
  (ADR-0016), stored with `shared_preferences` behind
  `CourseStorageService` (ADR-0017). Format: `docs/courses/README.md`.
  The UI is language-agnostic.
- Course texts are `Localized<T>` (ADR-0020): resolve them with
  `contentLanguageOf(context, course)`, and wrap course screens in
  `ContentLanguageScope`, so a screen never mixes two languages.
- Colors behind text come from a `ColorPair`; `contrast_test.dart`
  enforces WCAG AA (ADR-0018).
- After changing a `freezed`/`json_serializable` model, run
  `dart run build_runner build --delete-conflicting-outputs` and commit
  the generated files (ADR-0013).

## Code rules (see docs/guidelines/coding-standards.md)

- No raw colors, paddings, radii or UI strings in widgets: use
  `Theme.of(context)`, `AppColors`, `AppSpacing`, `AppRadii`,
  `AppLocalizations.of(context)`.
- **Every new text in English, Polish and Russian** (ADR-0019): add the
  key to `lib/l10n/app_en.arb` (with a `description`), `app_pl.arb` and
  `app_ru.arb` in the same change, with real translations.
  `test/l10n/arb_files_test.dart` fails otherwise.
- Import Material from `package:material_ui/material_ui.dart`, never the
  deprecated `package:flutter/material.dart`.
- Extract widgets into classes, not `_buildX()` methods. Use `const`.
- One public class per file, `snake_case` file names with mandatory
  suffixes (`_screen`, `_view_model`, `_repository`, `_service`, `_use_case`).
- Relative imports inside `lib/`; `package:learning_go/...` in tests.
- Add packages only with `flutter pub add`, only when needed, and record
  them in `docs/guidelines/dependencies.md`.
- Accessibility: 48×48 tap targets, semantics labels, contrast AA.

## Definition of done

Run and make pass, in this order:

```sh
dart format .
flutter analyze --fatal-infos
flutter test
```

New logic → unit tests. New screen → widget test. Bug fix → regression
test. Fakes go in `testing/fakes/`.

## Tooling

- Use the Dart and Flutter MCP server (`dart mcp-server`) for analysis,
  tests, pub.dev search and runtime introspection when available.
- Use the official skills from `flutter/agent-plugins` (for example
  `flutter-apply-architecture-best-practices`, `flutter-add-widget-test`,
  `flutter-build-responsive-layout`) when they match the task.

## Proactive Flutter hot reload (official rule from flutter/agent-plugins)

Whenever you edit a `.dart` file under `lib/`:

1. **Skip** for files outside `lib/` (`test/`, `integration_test/`, …) and
   for edits that only touch comments, docs or whitespace.
2. **Discover & connect** to running app instances with the Dart MCP
   server (`dtd` / `list_running_apps` / `vm_service`).
3. Run `hot_reload` after changing widgets (including `build` methods) or
   simple methods; run `hot_restart` after changing state initialization
   (`initState`), global/static state, or `main()`.

## Git

Conventional Commits (`feat(scope): summary`), small focused changes. Never
commit secrets or `.claude/settings.local.json`.
