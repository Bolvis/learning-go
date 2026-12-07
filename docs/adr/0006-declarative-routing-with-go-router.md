# ADR-0006: Declarative routing with go_router

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Bolvis

## Context

The app will have several screens (home, language/chapter list, lesson,
playground, settings) and must work on the web, where URLs and the back
button matter. Deep links such as `/go/lessons/variables` also make it easy
to jump straight to a lesson.

## Decision

We will use **`go_router`** (maintained by the Flutter team) with
`MaterialApp.router`.

- The router is defined in `lib/routing/router.dart`; route paths are
  constants in `lib/routing/routes.dart`. **No string literals for
  paths** anywhere else.
- Each route builds its screen *and* its ViewModel (see ADR-0004).
- Navigation is triggered from views with `context.go` / `context.push`,
  never from ViewModels.

`go_router` is added with `flutter pub add go_router` when the second
screen is introduced. Until then, `app.dart` uses `home:`.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Navigator 1.0 (`Navigator.push`) | Built in | No URLs/deep links, imperative |
| auto_route | Type-safe, code-gen | Third-party, code generation |
| **go_router** | Official Flutter package, URL-based, web-ready, used in official samples | Route parameters are strings |

## Consequences

- The web build gets real URLs and browser history.
- Lessons are deep-linkable.
