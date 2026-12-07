# ADR-0001: Record architecture decisions

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

This project will be developed over a long time, partly with AI coding
assistants, and possibly by people who were not there when decisions were
made. Without a written record, decisions get re-argued or silently
broken.

## Decision

We will record every architecture decision as a Markdown ADR in
`docs/adr/`, using the format in [template.md](template.md) (based on
Michael Nygard's original ADR format). The rules for numbering, status
and superseding are in the [ADR README](README.md).

Pull requests that make an architecture decision without an ADR will not
be merged. AI agents must follow the same rule (see
[ADR-0015](0015-ai-assisted-development.md)).

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Wiki pages | Easy to edit | Drifts from the code, no review |
| Comments in code | Close to the code | Scattered, no history of alternatives |
| ADRs in the repo | Versioned, reviewed in PRs, greppable by agents | Small writing overhead |

## Consequences

- Each decision leaves a short document behind, written in the same pull request.
- Newcomers and AI agents can read *why* the code looks the way it does.
