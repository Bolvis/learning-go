# Testing

Based on [ADR-0010](../adr/0010-testing-strategy.md).

## Commands

```sh
flutter test                         # unit + widget tests
flutter test --coverage              # with coverage (coverage/lcov.info)
flutter test integration_test        # end-to-end, needs a device/desktop
```

## Rules

- `test/` mirrors `lib/`: `lib/ui/features/home/views/home_screen.dart` →
  `test/ui/features/home/views/home_screen_test.dart`.
- Test names describe behavior: `'shows a friendly message when the run fails'`.
- Structure tests as Arrange, Act, Assert, separated by blank lines.
- Use fakes from `testing/fakes/`; configure them per test.
  Use `mockito` only when you must verify interactions.
- No network, no real file system, no real clock: inject them.
- Widget tests pump the screen with a ViewModel built from fakes, not the
  whole app (except smoke tests).
- Every bug fix comes with a regression test.

## What must be tested

| Code | Test |
| ---- | ---- |
| `utils/`, `domain/use_cases/` | Unit, all branches |
| `data/repositories/`, `data/services/` | Unit with fake services / fake HTTP client |
| `view_models/` | Unit: initial state, each command, success and error |
| `views/` | Widget: loading, content, error states; main interactions |
| Bundled courses | A test that parses every course in `assets/courses/` |
| Colors | `contrast_test.dart`: every color pair ≥ 4.5:1 (ADR-0018) |
| Critical flows | Integration test |
