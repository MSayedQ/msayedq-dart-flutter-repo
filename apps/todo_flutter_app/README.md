# todo_flutter_app

Flutter client with **clean architecture** (data / domain / presentation), **Drift** for SQLite persistence, and **Cubit** (`flutter_bloc`) for state.

## Run

```bash
cd apps/todo_flutter_app
flutter run
```

From monorepo root:

```bash
melos run todo:run
```

## Drift

Database schema lives in `lib/data/drift/`. After edits, run:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Tests

```bash
flutter test
```

Or via Melos: `melos run test:flutter`
