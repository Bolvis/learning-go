# ADR-0009: Dependency policy

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

Every package is code we didn't write, that may break on upgrade, may be
abandoned, or may not support all six platforms. A learning app has few
real needs.

## Decision

- Prefer, in this order: the Dart/Flutter SDK → packages published by the
  Dart or Flutter team (`flutter.dev`, `dart.dev`, `tools.dart.dev`
  publishers) → well-maintained third-party packages.
- A new dependency must: support every target platform we ship (or be
  isolated behind an interface), be actively maintained, and have a
  compatible license (MIT, BSD, Apache-2.0).
- Add dependencies only with `flutter pub add <name>` (which picks the
  current version), **only when the feature that needs them is
  implemented**, never "just in case".
- Every runtime dependency is listed with its reason in
  [docs/guidelines/dependencies.md](../guidelines/dependencies.md).
  Dependencies that shape the architecture also need their own ADR.
- `pubspec.lock` is committed (this is an app, not a package).

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Add packages freely | Fast | Bloat, breakage, license risk |
| **Explicit, documented policy** | Small, auditable dependency tree | Slight friction |

## Consequences

- The dependency list stays short and every entry has a reason.
