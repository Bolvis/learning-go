# ADR-0008: Strict static analysis and formatting

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

Consistency is what makes a codebase easy to read and easy for AI agents
to extend correctly. Rules that are only written in a document get
forgotten; rules enforced by tools don't.

## Decision

- `analysis_options.yaml` includes **`flutter_lints`** and turns on the
  analyzer's **strict modes** (`strict-casts`, `strict-inference`,
  `strict-raw-types`) plus a curated set of extra lints (async safety,
  `prefer_final_locals`, `prefer_relative_imports`, `directives_ordering`,
  `unawaited_futures`, …).
- Code is formatted with **`dart format`** (default line length 80).
- CI runs `dart format --set-exit-if-changed`, `flutter analyze
  --fatal-infos` and `flutter test` on every push and pull request. **Any
  lint, including infos, fails the build.**
- `// ignore:` comments must name the rule and include a reason:
  `// ignore: rule_name - reason`. File-wide ignores are not allowed.
- Changing the lint set requires a new ADR (or superseding this one).

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Plain `flutter_lints` | Zero config | Too permissive for a "strict" project |
| `very_good_analysis` | Very strict, maintained | Third-party, some rules are noisy for apps (e.g. public API docs everywhere) |
| **`flutter_lints` + strict modes + curated rules** | Strict where it matters, owned by us | We maintain the list |

## Consequences

- No style discussions in reviews: the tools decide.
- Generated files (`*.g.dart`, `*.freezed.dart`) are excluded from analysis.
