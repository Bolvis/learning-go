# Dependencies

Policy: [ADR-0009](../adr/0009-dependency-policy.md). Add packages with
`flutter pub add <name>` only when a feature needs them, and record them
here in the same pull request.

## Runtime

| Package | Publisher | Why | ADR |
| ------- | --------- | --- | --- |
| `flutter` (SDK) | flutter.dev | Framework | [0002](../adr/0002-use-flutter-for-all-platforms.md) |
| `material_ui` | flutter.dev | Material 3 widgets (replaces deprecated `package:flutter/material.dart`) | [0011](../adr/0011-playful-design-system.md) |
| `flutter_localizations` (SDK) | flutter.dev | Localized Material/Cupertino widgets, gen-l10n | [0007](../adr/0007-localization-with-gen-l10n.md), [0019](../adr/0019-every-text-in-english-polish-and-russian.md) |
| `intl` | dart.dev | Message formatting, plurals, dates for gen-l10n | [0007](../adr/0007-localization-with-gen-l10n.md) |
| `provider` | dash-overflow.net | Dependency injection only | [0004](../adr/0004-state-management-and-dependency-injection.md) |
| `go_router` | flutter.dev | Declarative, URL-based routing | [0006](../adr/0006-declarative-routing-with-go-router.md) |
| `freezed_annotation` | dash-overflow.net | Annotations for immutable domain models | [0013](../adr/0013-immutable-models-with-freezed.md) |
| `json_annotation` | google.dev | Annotations for course file models | [0013](../adr/0013-immutable-models-with-freezed.md) |
| `file_selector` | flutter.dev | Picking a course file to import (all platforms) | [0016](../adr/0016-courses-as-importable-json-files.md) |
| `shared_preferences` | flutter.dev | Storing imported courses (all platforms, incl. web) | [0017](../adr/0017-store-imported-courses-in-shared-preferences.md) |

## Development

| Package | Publisher | Why | ADR |
| ------- | --------- | --- | --- |
| `flutter_test` (SDK) | flutter.dev | Unit and widget tests | [0010](../adr/0010-testing-strategy.md) |
| `flutter_lints` | flutter.dev | Lint baseline | [0008](../adr/0008-strict-static-analysis-and-formatting.md) |
| `build_runner` | tools.dart.dev | Runs code generation | [0013](../adr/0013-immutable-models-with-freezed.md) |
| `freezed` | dash-overflow.net | Generates immutable domain models | [0013](../adr/0013-immutable-models-with-freezed.md) |
| `json_serializable` | google.dev | Generates JSON parsing for course files | [0013](../adr/0013-immutable-models-with-freezed.md) |
| `shared_preferences_platform_interface` | flutter.dev | In-memory storage in tests | [0017](../adr/0017-store-imported-courses-in-shared-preferences.md) |

## Approved, to be added when first needed

| Package | When | ADR |
| ------- | ---- | --- |
| `http` | First network service | [0014](../adr/0014-code-execution-strategy.md) |
| `integration_test` (SDK) | First integration test | [0010](../adr/0010-testing-strategy.md) |
