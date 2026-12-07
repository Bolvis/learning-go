# ADR-0010: Testing strategy

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

The layered architecture (ADR-0003) makes most logic testable without a
device. We want fast feedback, confidence when refactoring, and tests
that AI agents can run themselves.

## Decision

| Level | Tool | What | Required for |
| ----- | ---- | ---- | ------------ |
| Unit | `flutter_test` / `package:test` | ViewModels, repositories, use cases, services (with fakes), utils | Every new class with logic |
| Widget | `flutter_test` (`WidgetTester`) | Screens and non-trivial widgets with fake ViewModel dependencies | Every new screen |
| Integration | `integration_test` | Critical user flows (open lesson → run code → see result) | Each major flow |

Rules:

- `test/` mirrors `lib/` one-to-one: `lib/a/b.dart` → `test/a/b_test.dart`.
- Use hand-written **fakes** from `testing/fakes/` (e.g.
  `FakeLessonRepository implements LessonRepository`), not mocks, by
  default. `mockito` is allowed only for interaction-heavy cases.
- Shared test data lives in `testing/fixtures/`.
- Tests never touch the network or real file system.
- A bug fix starts with a failing test that reproduces it.
- Coverage is collected in CI (`flutter test --coverage`); there is no
  hard threshold, but new code in `data/`, `domain/` and `view_models/`
  is expected to be fully covered.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Mock-heavy (`mockito` everywhere) | Quick to write | Brittle, tests implementation details, needs code-gen |
| Golden tests for all screens | Catch visual changes | Font/platform flakiness; maybe later for the design system |
| **Fakes + layered tests** | Matches official Flutter guidance, fast, stable | Fakes need maintaining |

## Consequences

- Every abstract repository gets a fake in `testing/fakes/`.
- CI fails on any failing test.
