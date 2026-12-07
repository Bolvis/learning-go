# ADR-0014: Code execution strategy

- **Status:** Proposed. Needs a decision before the playground feature is built.
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

The core of the app is: the learner writes code, presses **Run**, and
immediately sees something happen. Go is a compiled language, and the app
runs on six platforms, of which mobile and web cannot run a Go toolchain.
The same problem will come back for every future language.

For a Swift-Playgrounds-like experience (a character in a world reacting
to code), the app must also *understand* what the program did, not only
show its text output.

## Decision (proposed)

1. Define a language-agnostic **`CodeRunner`** interface in the data layer:
   `Future<Result<RunOutcome>> run(RunRequest request)`, where
   `RunOutcome` contains compile errors, stdout/stderr, exit status and
   a list of **events** (see 3).
2. First implementation: **`GoPlaygroundRunner`**, which sends code to
   the official Go Playground compile endpoint over HTTPS. It works on
   all six platforms with zero setup. Respect its usage terms; add
   rate-limiting and a clear "you're offline" state.
3. **Event protocol for "world" lessons:** lessons ship a small Go helper
   package (prelude) whose functions (`MoveForward()`, `PickUp()`, …)
   print machine-readable event lines (e.g. `@@event {"type":"move"}`).
   The runner separates events from normal output and the UI animates
   them. This keeps the world logic in the app and the learner's code in
   real Go.
4. Later, optional: **`LocalGoRunner`** for desktop when `go` is found on
   `PATH` (offline, real toolchain), chosen automatically through the
   repository.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Go Playground API | Real Go, every platform, no setup | Needs internet, external service limits, no stdin |
| Local Go toolchain (`Process.run`) | Offline, real Go, real `go` CLI experience | Desktop only, learner must install Go |
| Own sandbox backend (e.g. Piston/Judge0) | Control, many languages | Hosting, cost, security operations |
| Embedded interpreter (e.g. yaegi via FFI/WASM) | Offline everywhere | Complex build per platform, not 100% Go |
| Simulated pseudo-Go in Dart | Offline, total control | Not real Go: teaches the wrong thing |

## Consequences

- Open questions to decide before acceptance: is internet acceptable as a
  requirement for v1? Should desktop prefer the local toolchain?
- Whatever is chosen, the UI depends only on `CodeRunner`, so the
  decision can be revisited without touching screens.
