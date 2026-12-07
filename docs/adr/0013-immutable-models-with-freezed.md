# ADR-0013: Immutable models with freezed and json_serializable

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

Domain models (Lesson, Chapter, RunResult, Progress) must be immutable,
support value equality and `copyWith`, and data models must be parsed
from JSON (lesson files, Go Playground responses). Writing `==`,
`hashCode`, `copyWith` and `fromJson` by hand is error-prone.

## Decision

- All models in `data/models/` and `domain/models/` are **immutable**.
- We use **`freezed`** for value types and sealed unions, and
  **`json_serializable`** for JSON mapping in `data/models/`, both via
  `build_runner`. This is the approach suggested by the official Flutter
  architecture skill.
- Generated files (`*.freezed.dart`, `*.g.dart`) **are committed**, so the
  project builds without running code generation first; CI checks they are
  up to date (`dart run build_runner build --delete-conflicting-outputs`
  followed by `git diff --exit-code`).
- Tiny types (fewer than three fields, no JSON) may be plain Dart classes
  with `final` fields or records.

The packages are added when the first model is created.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Hand-written classes | No code-gen | Boilerplate, equality bugs |
| `built_value` | Mature | Verbose, less idiomatic in modern Dart |
| Dart records only | Built in | No named type, no `copyWith`, no JSON |
| **freezed + json_serializable** | Concise, sealed unions, widely used, recommended by official skill | Code-gen step |

## Consequences

- The CI workflow gets a code-generation freshness check once the first
  model exists.
