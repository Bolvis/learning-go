# Architecture Decision Records

Every architecture decision in this project is written down as an ADR
(see [ADR-0001](0001-record-architecture-decisions.md)).

## How to add an ADR

1. Copy [template.md](template.md) to `NNNN-short-kebab-title.md`, with the
   next free number. Numbers are never reused.
2. Fill it in with status **Proposed** and open a pull request.
3. Once merged, set the status to **Accepted**.
4. ADRs are **immutable** once accepted. To change a decision, write a new
   ADR and mark the old one `Superseded by ADR-XXXX`; only the status line
   of the old ADR is edited.
5. Add the ADR to the index below in the same pull request.

### When is an ADR required?

- adding or replacing a runtime dependency that shapes the code (state
  management, routing, storage, networking, code generation…)
- changing the folder structure, layering or dependency rules
- changing lint rules, CI gates or the testing strategy
- anything a newcomer would ask "why is it done this way?" about

## Index

| ADR | Title | Status |
| --- | ----- | ------ |
| [0001](0001-record-architecture-decisions.md) | Record architecture decisions | Accepted |
| [0002](0002-use-flutter-for-all-platforms.md) | Use Flutter for all platforms | Accepted |
| [0003](0003-layered-mvvm-architecture.md) | Layered MVVM architecture and folder structure | Accepted |
| [0004](0004-state-management-and-dependency-injection.md) | State management with ChangeNotifier, DI with provider | Accepted |
| [0005](0005-result-type-for-error-handling.md) | Result type for error handling | Accepted |
| [0006](0006-declarative-routing-with-go-router.md) | Declarative routing with go_router | Accepted |
| [0007](0007-localization-with-gen-l10n.md) | Localization with gen-l10n | Accepted |
| [0008](0008-strict-static-analysis-and-formatting.md) | Strict static analysis and formatting | Accepted |
| [0009](0009-dependency-policy.md) | Dependency policy | Accepted |
| [0010](0010-testing-strategy.md) | Testing strategy | Accepted |
| [0011](0011-playful-design-system.md) | Playful design system on Material 3 | Accepted |
| [0012](0012-lessons-as-data-and-language-packs.md) | Lessons as data, organized in language packs | Superseded by 0016 |
| [0013](0013-immutable-models-with-freezed.md) | Immutable models with freezed and json_serializable | Accepted |
| [0014](0014-code-execution-strategy.md) | Code execution strategy | Accepted |
| [0015](0015-ai-assisted-development.md) | AI-assisted development setup | Accepted |
| [0016](0016-courses-as-importable-json-files.md) | Courses as importable JSON files | Accepted |
| [0017](0017-store-imported-courses-in-shared-preferences.md) | Store imported courses with shared_preferences | Accepted |
| [0018](0018-contrast-enforced-by-tests.md) | Color contrast is enforced by tests | Accepted |
| [0019](0019-every-text-in-english-polish-and-russian.md) | Every user-facing text in English, Polish and Russian | Accepted |
| [0020](0020-multilingual-course-files.md) | Multilingual course files | Accepted |
| [0021](0021-check-output-against-expected-output.md) | Check the learner's program against expected output | Proposed |
| [0022](0022-windows-test-installer-with-iexpress.md) | Build a Windows test installer with IExpress | Proposed |
