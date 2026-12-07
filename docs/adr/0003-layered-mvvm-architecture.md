# ADR-0003: Layered MVVM architecture and folder structure

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

We want a structure that stays understandable as the app grows (lessons,
code editor, code runner, progress tracking, several languages), that is
easy to test, and that AI agents can follow without guessing. The Flutter
team publishes an official architecture guide
(<https://docs.flutter.dev/app-architecture>) and a matching agent skill
(`flutter-apply-architecture-best-practices`).

## Decision

We will follow the official Flutter architecture recommendations:

- **UI layer**: *Views* (widgets) + *ViewModels* (`ChangeNotifier`), MVVM.
- **Domain layer** (optional per feature): *use cases* for logic that is
  complex or shared between ViewModels; *domain models*.
- **Data layer**: *Services* (stateless wrappers around external APIs,
  the file system, platform channels) and *Repositories* (the single
  source of truth, turning service models into domain models).

Dependency direction is strictly **UI → Domain → Data**. Lower layers
never import higher ones. Views never talk to repositories or services
directly.

Folder layout (UI grouped by feature, data/domain grouped by type, like
Flutter's *Compass* sample app):

```text
lib/
├── main.dart            # entry point only
├── app.dart             # root widget
├── config/              # dependency wiring (providers), environment
├── routing/             # router + route names
├── data/
│   ├── models/          # API / storage models (serialization shapes)
│   ├── repositories/    # repositories (abstract + implementations)
│   └── services/        # external API, file, process, platform wrappers
├── domain/
│   ├── models/          # immutable domain models used by the UI
│   └── use_cases/       # optional cross-repository logic
├── ui/
│   ├── core/            # theme, shared widgets, strings
│   └── features/<feature>/
│       ├── view_models/
│       ├── views/       # screens (one per route)
│       └── widgets/     # widgets private to the feature
├── l10n/                # ARB files (ADR-0007)
└── utils/               # tiny, dependency-free helpers (Result, …)
test/                    # mirrors lib/
testing/                 # fakes and fixtures shared by tests
integration_test/        # end-to-end flows
assets/                  # images, lesson content (ADR-0012)
```

The detailed rules are in
[docs/guidelines/architecture.md](../guidelines/architecture.md) and
[docs/guidelines/project-structure.md](../guidelines/project-structure.md).

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Feature-first everything (each feature owns its data) | High cohesion | Data shared between features (progress, lessons) ends up duplicated or cross-imported |
| Clean Architecture (strict 3 layers everywhere) | Very explicit | Lots of boilerplate for simple features |
| **Official Flutter layered MVVM** | Documented by the Flutter team, matches official AI skills, domain layer is optional | Some indirection for very small features |

## Consequences

- ViewModels and repositories can be unit-tested with fakes from `testing/`.
- Each new feature follows a fixed workflow (see architecture guideline).
- Repositories are declared as abstract classes, so implementations can
  be swapped (e.g. a remote vs. local code runner).
