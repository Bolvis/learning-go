# ADR-0014: Code execution strategy

- **Status:** Accepted
- **Date:** 2026-12-08
- **Deciders:** Bolvis

## Context

The core of the app is: the learner writes code, presses **Run**, and
immediately sees something happen, without leaving the app. Go is a
compiled language, and the app runs on six platforms, of which mobile and
web cannot run a Go toolchain. The same problem will come back for every
future language.

## Decision

1. The learner edits the code **in the lesson screen** (prefilled with the
   lesson's `starterCode`), presses **Run** and sees the output there.
2. The UI depends only on the language-agnostic
   **`CodeRunnerRepository`**:
   `run(programmingLanguage, code, input, stop) → Result<ProgramRun>`.
   `ProgramRun` holds the status (finished, compile error, timed out,
   stopped), the program's output and errors, and its exit code.
3. The only implementation runs code with the **local Go toolchain**
   (`GoToolchainService`, `dart:io` `Process`): it writes `main.go` to a
   temporary folder, runs `go build`, then runs the program with the
   learner's input on stdin. It looks for `go` on `PATH` and in the usual
   install folders, because desktop apps started from a launcher often
   get a short `PATH`.
4. Safety limits: the program is killed after 10 seconds, when it prints
   more than 64 KiB, or when the learner presses **Stop**. The temporary
   folder is always deleted.
5. Where it can't run (web, mobile, or no Go installed), the lesson says
   so instead of failing silently: on web and mobile the starter code is
   shown read-only as before.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Go Playground API | Real Go, every platform, no setup | Needs internet, external service limits, no stdin |
| **Local Go toolchain (`Process`)** | Offline, real Go, stdin, real `go` experience | Desktop only, learner must install Go |
| Own sandbox backend (e.g. Piston/Judge0) | Control, many languages | Hosting, cost, security operations |
| Embedded interpreter (e.g. yaegi via FFI/WASM) | Offline everywhere | Complex build per platform, not 100% Go |
| Simulated pseudo-Go in Dart | Offline, total control | Not real Go: teaches the wrong thing |

## Consequences

- Running code is desktop-only and requires Go (go.dev/dl). The learner
  is told how to install it.
- The learner's program runs with the learner's own permissions, like
  running it in a terminal. That is acceptable because the code is their
  own, not downloaded.
- macOS: the app is sandboxed; running the toolchain from a sandboxed app
  is untested and may require dropping `com.apple.security.app-sandbox`
  (a separate decision).
- Other runners (Go Playground for web/mobile, other languages) can be
  added later behind `CodeRunnerRepository` without touching screens.
- No new dependency is needed; `http` is no longer pre-approved for this.
