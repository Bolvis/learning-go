# ADR-0005: Result type for error handling

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

Loading lessons, saving progress and running code can all fail (network,
I/O, compile errors). Thrown exceptions are invisible in method
signatures, so callers forget to handle them, and a crash in front of a
beginner is the worst possible experience.

## Decision

Services and repositories return **`Result<T>`** (`lib/utils/result.dart`),
a sealed class with two cases, `Ok<T>` and `Err<T>`, as recommended by
the Flutter architecture guide. Callers handle both cases with an
exhaustive `switch`.

- Services catch exceptions at the boundary and convert them to `Err`.
- Repositories and use cases propagate or transform `Result`s; they never
  throw for expected failures.
- ViewModels turn `Err` into friendly UI state (a message, a retry button).
- Programming errors (bugs) may still throw; they are not wrapped.

A user's *Go compile error* is **not** an `Err`: it is a successful run
with a failed outcome, modeled in the domain (see ADR-0014).

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Exceptions everywhere | Idiomatic Dart, no wrapper | Not visible in types, easy to forget |
| `fpdart` `Either` | Rich functional API | Heavy dependency and paradigm for a small app |
| **Own sealed `Result`** | ~40 lines, exhaustive switch from Dart 3, matches official guide | Small amount of own code |

## Consequences

- Error handling is visible in every signature and checked by the compiler.
- No `try/catch` in ViewModels or views.
