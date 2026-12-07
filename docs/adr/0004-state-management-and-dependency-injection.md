# ADR-0004: State management with ChangeNotifier, DI with provider

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

ViewModels need to notify views of changes, and repositories/services
need to be handed to ViewModels without global singletons. There are many
Flutter state-management libraries; picking several would make the code
inconsistent.

## Decision

- ViewModels **extend `ChangeNotifier`** and expose read-only state
  (getters, immutable models) plus methods (commands) for user actions.
- Views rebuild with **`ListenableBuilder`** (or `ValueListenableBuilder`
  for single values). No `setState` for anything except purely visual,
  local widget state (e.g. an animation toggle).
- Dependencies are injected through **constructors**. App-wide wiring
  (services, repositories) is done once in `lib/config/dependencies.dart`
  with **`provider`**. ViewModels are created in the router, reading
  their repositories with `context.read<T>()`, and passed to the screen
  through its constructor.
- `provider` is used **only for DI**, not as a second state-management
  mechanism (no `context.watch` / `Consumer` in views).

`provider` is added with `flutter pub add provider` when the first
repository is introduced.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Riverpod | Compile-safe, powerful | Own paradigm, more concepts to learn, diverges from official samples |
| Bloc | Very structured | Verbose for a small app |
| get_it (service locator) | Simple | Hidden global dependencies, harder to test |
| **ChangeNotifier + provider for DI** | What the official Flutter architecture guide and agent skills use, minimal dependencies | Manual `notifyListeners()` calls |

## Consequences

- One way to do state, everywhere. A reviewer rejects any other pattern.
- ViewModels are plain Dart classes, trivially unit-testable.
