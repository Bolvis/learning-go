# Architecture

Based on [ADR-0003](../adr/0003-layered-mvvm-architecture.md),
[ADR-0004](../adr/0004-state-management-and-dependency-injection.md) and
[ADR-0005](../adr/0005-result-type-for-error-handling.md), following the
official guide: <https://docs.flutter.dev/app-architecture>.

## Layers

```text
┌──────────────── UI layer (lib/ui) ────────────────┐
│  View (widget) ──listens to──▶ ViewModel          │
│        └──calls commands──▶ ViewModel             │
└───────────────────────────┬───────────────────────┘
                            ▼
┌──────── Domain layer (lib/domain), optional ──────┐
│  Use case ── domain models                        │
└───────────────────────────┬───────────────────────┘
                            ▼
┌──────────────── Data layer (lib/data) ────────────┐
│  Repository (single source of truth)              │
│        └──uses──▶ Service (API / file / process)  │
└───────────────────────────────────────────────────┘
```

## Dependency rules

1. Imports flow **downwards only**: `ui → domain → data → utils`.
   `data` must not import `ui`; `domain` must not import `ui`.
2. **Views** import only their ViewModel, domain models, `ui/core` and
   other widgets. A view must not import anything from `data/`.
3. **ViewModels** receive repositories/use cases through the constructor.
   From Flutter they may import only `package:flutter/foundation.dart`
   (for `ChangeNotifier`), and they must never hold a `BuildContext`.
4. **Repositories** are declared as `abstract class XRepository` with one
   or more implementations (`XRepositoryRemote`, `XRepositoryLocal`). They
   return domain models wrapped in `Result`.
5. **Services** are stateless, wrap exactly one external source, return
   `Result<DataModel>`, and are the only place that may catch
   exceptions from I/O.
6. Only `lib/config/` knows concrete implementations; everything else
   depends on abstractions.
7. No global mutable state, no singletons (`static` instances, `get_it`).

## ViewModel shape

```dart
class LessonViewModel extends ChangeNotifier {
  LessonViewModel({required LessonRepository lessonRepository})
    : _lessonRepository = lessonRepository;

  final LessonRepository _lessonRepository;

  Lesson? _lesson;
  Lesson? get lesson => _lesson;          // read-only state

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Exception? _error;
  Exception? get error => _error;

  Future<void> load(String lessonId) async { // a command
    _isLoading = true;
    notifyListeners();

    switch (await _lessonRepository.getLesson(lessonId)) {
      case Ok(:final value):
        _lesson = value;
        _error = null;
      case Err(:final error):
        _error = error;
    }

    _isLoading = false;
    notifyListeners();
  }
}
```

## Workflow: adding a feature

1. **Domain models**: immutable (`freezed`, see ADR-0013) in `domain/models/`.
2. **Service**: in `data/services/` if a new external source is needed.
3. **Repository**: abstract class + implementation in `data/repositories/`.
4. **Fake**: `testing/fakes/fake_<name>_repository.dart`.
5. **Use case**: only if logic is complex or shared between ViewModels.
6. **ViewModel**: `ui/features/<feature>/view_models/`, with unit tests.
7. **View**: `ui/features/<feature>/views/<feature>_screen.dart`, with a
   widget test.
8. **Wire up**: register implementations in `config/dependencies.dart`,
   add the route in `routing/`.
9. **Verify**: `dart format .`, `flutter analyze --fatal-infos`, `flutter test`.
10. **Document**: an ADR if any decision was made; update
    `dependencies.md` if a package was added.
