# ADR-0002: Use Flutter for all platforms

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

The app is a colorful, playful environment for learning programming
(starting with Go), inspired by the *feel* of Swift Playgrounds. Swift
Playgrounds only runs on Apple devices; this app must run on whatever the
learner has: Windows, Linux, macOS, Android, iOS and, ideally, the web.

## Decision

We will build the app with **Flutter** (Dart), from a single codebase, and
target Android, iOS, Linux, macOS, Windows and web.

Platform folders (`android/`, `ios/`, `linux/`, `macos/`, `windows/`,
`web/`) are generated with `flutter create` and treated as mostly
generated code: changes to them are allowed only when a feature needs
them, and must be explained in the pull request.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Native per platform | Best platform fit | 5+ codebases, impossible for a small team |
| Electron / Tauri + web stack | Familiar web tech | Weak mobile story, heavier runtime (Electron) |
| Kotlin / Compose Multiplatform | Good native interop | Younger iOS/web/desktop support, smaller ecosystem |
| React Native | Large ecosystem | Desktop support is third-party |
| **Flutter** | One codebase for 6 targets, own renderer gives full control over a playful, animated UI, strong tooling and AI support | Dart is one more language; app size larger than native |

## Consequences

- The UI looks identical on every platform, which suits a branded, playful app.
- Platform-specific capabilities (running a local Go toolchain, file
  system access) must be put behind interfaces, because they won't exist
  on every target (see [ADR-0014](0014-code-execution-strategy.md)).
