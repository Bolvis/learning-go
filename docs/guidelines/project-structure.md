# Project structure

```text
.
├── AGENTS.md / CLAUDE.md     # instructions for AI agents (ADR-0015)
├── analysis_options.yaml     # strict lints (ADR-0008), don't relax without an ADR
├── pubspec.yaml
├── assets/
│   ├── images/
│   └── courses/              # bundled example course(s) (ADR-0016)
├── docs/
│   ├── adr/                  # architecture decision records
│   ├── courses/              # course file format + JSON Schema
│   └── guidelines/           # these documents
├── lib/
│   ├── main.dart             # runApp only
│   ├── app.dart              # root widget (MaterialApp)
│   ├── config/               # dependency wiring, environment config
│   ├── routing/              # router.dart, routes.dart
│   ├── data/
│   │   ├── models/           # serialization shapes (JSON ↔ Dart)
│   │   ├── repositories/     # <name>_repository.dart (+ _local/_remote impls)
│   │   └── services/         # <name>_service.dart / <name>_client.dart
│   ├── domain/
│   │   ├── models/           # app-wide immutable models
│   │   └── use_cases/        # <verb>_<noun>_use_case.dart
│   ├── l10n/                 # app_en.arb, app_pl.arb, app_ru.arb (ADR-0007, ADR-0019)
│   │   └── generated/        # gen-l10n output, git-ignored
│   ├── ui/
│   │   ├── core/
│   │   │   ├── theme/        # design tokens + ThemeData (ADR-0011)
│   │   │   └── widgets/      # shared, reusable widgets
│   │   └── features/
│   │       └── <feature>/
│   │           ├── view_models/<feature>_view_model.dart
│   │           ├── views/<feature>_screen.dart
│   │           └── widgets/  # widgets used only by this feature
│   └── utils/                # result.dart and other tiny helpers
├── test/                     # mirrors lib/ exactly
├── tool/
│   └── installer/windows/    # test installer build scripts (ADR-0022)
├── testing/
│   ├── fakes/                # fake_<name>_repository.dart, fake_<name>_service.dart
│   ├── fixtures/             # sample courses, JSON payloads
│   └── test_app.dart         # wraps a screen with theme + localizations
└── integration_test/         # <flow>_test.dart
```

## Rules

- **One public widget/class per file**; the file is named after it in
  `snake_case` (`LessonCard` → `lesson_card.dart`). Private helpers
  (`_Header`) may share the file.
- **Suffixes are mandatory**: `_screen`, `_view_model`, `_repository`,
  `_service`, `_use_case`, `_test`, `fake_` prefix for fakes.
- A **feature** is a user-facing area with its own route(s): `home`,
  `lessons`, `playground`, `settings`… Features must not import each
  other's `view_models/` or `widgets/`. Anything shared moves to
  `ui/core/widgets/`.
- **No new top-level folders** in `lib/` without an ADR.
- **No `index.dart` / barrel files**: import what you use, so
  dependencies stay visible.
- Inside `lib/`, use **relative imports**; tests import
  `package:learning_go/...`.
- Platform folders (`android/`, `ios/`, `linux/`, `macos/`, `windows/`,
  `web/`) come from `flutter create`; edit them only when a feature
  requires it.
