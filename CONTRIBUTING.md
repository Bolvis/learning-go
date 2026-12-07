# Contributing

Thanks for helping someone learn to code! 💜

1. Read the [development guidelines](docs/guidelines/README.md) and skim
   the [ADRs](docs/adr/README.md).
2. Create a branch: `feat/<something>` (see
   [git workflow](docs/guidelines/git-workflow.md)).
3. Make your change following the
   [architecture workflow](docs/guidelines/architecture.md#workflow-adding-a-feature).
4. Run `dart format .`, `flutter analyze --fatal-infos` and `flutter test`.
5. Open a pull request and complete the checklist.

Making an architecture decision? Add an ADR in the same pull request.

## Working with AI assistants

Follow the official Flutter AI setup: <https://docs.flutter.dev/ai/get-started>.
For Claude Code:

```sh
claude plugin marketplace add flutter/agent-plugins
claude plugin install dart-flutter@dart-flutter
```

The plugin's Dart MCP server needs `dart` on your `PATH`. Agents read
[AGENTS.md](AGENTS.md) (Claude Code via `CLAUDE.md`).

By contributing you agree that your contributions are licensed under the
[MIT License](LICENSE).
