# ADR-0021: Check the learner's program against expected output

- **Status:** Proposed
- **Date:** 2026-12-12
- **Deciders:** Dawid Stasiak
- **Amends:** [ADR-0016](0016-courses-as-importable-json-files.md) (course format), builds on [ADR-0014](0014-code-execution-strategy.md)

## Context

Since ADR-0014 the learner can run their code in the lesson, but has to
judge on their own whether the output is right, by comparing it with the
example run. A young learner often can't tell whether a small difference
matters, and gets no "you did it!" moment. The course author knows what a
correct program prints, so the app can check it.

## Decision

- A lesson may have **`checks`**: a list of test cases. Each case has an
  optional **`input`** (what is typed, as if by the learner) and a
  required **`expectedOutput`** (what the program must print). Both are
  texts, so they accept a string, an array of lines or a translation
  object (ADR-0020); with declared `languages`, both must be complete.
- Several cases let an author catch a program that just prints the one
  answer it was shown, e.g. a greeting checked with two different names.
- When a lesson has checks and code can run, the lesson shows a
  **Check** button. The domain use case `CheckSolutionUseCase` runs the
  code once per case through `CodeRunnerRepository` (no change to its
  interface), in order, and **stops at the first failing case**.
- A case **passes** when the program finished with exit code 0, its
  output was not cut off, and its standard output equals the expected
  output after normalizing: `\r\n` becomes `\n`, trailing spaces on each
  line and blank lines at the end are ignored. Everything else counts,
  including letter case and spaces inside a line, because that is what
  the task asked for. Standard error is not compared.
- On failure the learner sees which case failed, what was typed, the
  expected output and what the program printed. If the code does not
  compile, runs too long or crashes, they see the usual run message
  instead.
- `exampleRun` stays as it is: it is the transcript shown to the
  learner, and cannot be compared with standard output reliably, because
  typed input is not printed and prompts may lack a new line.
- The optional field keeps `schemaVersion` at `1`; files without checks
  work as before.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Derive the expected output from `exampleRun` | No extra writing for authors | The transcript can't match standard output when a prompt uses `Print` without a new line; one case only |
| One `expectedOutput` per lesson | Simplest to write | One case is easy to fake by printing the answer |
| Exact byte comparison | Simple, strict | Fails on invisible trailing spaces and Windows line endings, which frustrates beginners |
| Author-written test code (`go test`) | Checks functions, not only output | Far harder to write and to explain to a learner |
| **List of input / expected-output cases, lenient about trailing whitespace** | Several cases, easy to write, clear feedback | One build per case (fast thanks to Go's build cache) |

## Consequences

- Authors document checks in `docs/courses/README.md` and the JSON Schema.
- The example course has checks for every lesson, and a test runs each
  example solution against its checks where Go is installed.
- Checking only looks at output; it cannot tell whether the learner used
  the construct the lesson teaches.
- A batch-run API on `CodeRunnerRepository` can be added later if one
  build per case turns out to be slow.
