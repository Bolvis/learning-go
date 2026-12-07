# ADR-0015: AI-assisted development setup

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

This project is developed with AI coding assistants (Claude Code, and
possibly others). The Flutter team documents an official setup at
<https://docs.flutter.dev/ai/get-started>: the **Dart and Flutter MCP
server** (`dart mcp-server`), **agent skills** from `flutter/agent-plugins`
and `dart-lang/skills`, and **rules files** added to each assistant's
instruction file (e.g. `CLAUDE.md` for Claude Code,
`.github/copilot-instructions.md` for Copilot, `.cursor/rules/` for
Cursor).

## Decision

- **`AGENTS.md`** at the repository root is the single source of truth for
  agent instructions: project rules, commands, architecture summary and
  the official Flutter hot-reload rule.
- **`CLAUDE.md`** only imports `AGENTS.md` (`@AGENTS.md`), so the rules
  are not duplicated. Other assistants get a one-line pointer file if
  they are adopted.
- Contributors using Claude Code install the official plugin:
  `claude plugin marketplace add flutter/agent-plugins` and
  `claude plugin install dart-flutter@dart-flutter`. That plugin provides
  the Dart MCP server (needs `dart` on `PATH`) and the official skills.
- Agents follow the same rules as humans: guidelines in `docs/guidelines`,
  an ADR for every architecture decision, and green format/analyze/test
  before declaring work done.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| No agent instructions | Nothing to maintain | Agents guess conventions, inconsistent code |
| Separate full rule files per tool | Tool-specific tuning | Duplication drifts |
| **AGENTS.md + thin per-tool pointers** | One source of truth, works across tools | Per-tool features (globs) used less |

## Consequences

- Updating a rule means editing `AGENTS.md` (and the guideline it summarizes).
