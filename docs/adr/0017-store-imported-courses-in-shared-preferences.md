# ADR-0017: Store imported courses with shared_preferences

- **Status:** Accepted
- **Date:** 2026-12-07
- **Deciders:** Dawid Stasiak

## Context

Imported courses (ADR-0016) must survive app restarts on all six platforms,
including the web, which has no regular file system. Courses are small
text documents (a few to a few hundred KB) and are read whole.

## Decision

- Imported courses are stored with the official **`shared_preferences`**
  package, using the asynchronous **`SharedPreferencesAsync`** API.
- The **original JSON text** is stored (key `courses.json.<id>`), not a
  re-serialized model, and is parsed again on load. This keeps the
  author's file intact and lets newer app versions re-interpret it.
  An ordered list of course ids is kept under `courses.ids`.
- All access goes through `CourseStorageService`
  (`data/services/course_storage_service.dart`). Nothing else touches
  `shared_preferences`, so the storage can be replaced without touching
  repositories or UI.
- A stored course that no longer parses is skipped, not fatal.

## Alternatives considered

| Option | Pros | Cons |
| ------ | ---- | ---- |
| Files in the app support folder (`path_provider`) | Inspectable on desktop | No web support, needs a second implementation |
| SQLite (`drift`/`sqflite`) | Queries, migrations | Overkill for a handful of documents; third-party, code-gen |
| Hive / Isar | Fast, simple | Third-party, uncertain maintenance |
| **`shared_preferences` (async API)** | Official, all platforms incl. web, almost no code | Not meant for large data; no queries |

## Consequences

- If courses grow large (many MB) or we need queryable progress data,
  this ADR should be superseded (e.g. by a database), behind the same
  `CourseStorageService` interface.
- Tests use `InMemorySharedPreferencesAsync` from
  `shared_preferences_platform_interface`.
