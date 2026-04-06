# Msayedq Dart & Flutter monorepo

Production-oriented monorepo containing Flutter apps, a Jaspr SSR web app, a Shelf REST server, a Serverpod backend, and shared Dart packages. Tooling uses **Dart pub workspaces** and **Melos 7**. Workspace scripts are defined under the `melos:` key in the root `pubspec.yaml` (Melos 7 style).

## Requirements

- Dart **3.10+** (for Jaspr dot-shorthand syntax and workspace tooling)
- Flutter **stable** (for `apps/todo_flutter_app` and `serverpod_backend_flutter`)
- Optional: Docker (for Serverpod PostgreSQL via `docker-compose`)

## Bootstrap

From the repository root:

```bash
flutter pub get
melos bootstrap
```

Regenerate Drift code after schema changes:

```bash
cd apps/todo_flutter_app
dart run build_runner build --delete-conflicting-outputs
```

Regenerate Serverpod code after changing `*.spy.yaml` or endpoints:

```bash
cd servers/serverpod_backend/serverpod_backend_server
serverpod generate
```

## Workspace layout

| Path | Role |
|------|------|
| `packages/core` | Logging, config, errors |
| `packages/shared` | Shared `User` / `Todo` models and API helpers |
| `packages/ui_kit` | Flutter widgets and theme |
| `apps/todo_flutter_app` | Flutter + Drift + Cubit todo app |
| `apps/shelf_server_app` | Shelf REST API (`/health`, `/todos`, `/users`) |
| `apps/jaspr_web_app` | Jaspr SSR site (Home + Todos calling Shelf) |
| `servers/serverpod_backend` | Serverpod server + client + Flutter template |

## Melos scripts

| Command | Purpose |
|---------|---------|
| `melos run analyze` | `dart analyze` at root |
| `melos run format` | `dart format .` |
| `melos run format_check` | Check formatting |
| `melos run test` | `dart test` in non-Flutter packages with a `test/` folder (Serverpod server integration tests are excluded; they need Postgres) |
| `melos run test:flutter` | `flutter test` in Flutter packages that define a `test/` folder |
| `melos run todo:run` | Run the Flutter todo app |
| `melos run shelf:run` | Run Shelf on `PORT` (default **8083**) |
| `melos run jaspr:run` | Run Jaspr (`jaspr serve`) |
| `melos run serverpod:run` | Run Serverpod with migrations |

## Environment variables

| Variable | Used by | Notes |
|----------|---------|--------|
| `PORT` | Shelf | Default `8083` |
| `APP_ENV`, `API_BASE_URL` | `core` `AppConfig` | Defaults for local dev |
| `SHELF_BASE_URL` | Jaspr (`--dart-define`) | Default `http://localhost:8083` |

## Serverpod + Postgres

```bash
cd servers/serverpod_backend/serverpod_backend_server
docker compose up -d
dart run bin/main.dart --apply-migrations
```

API ports are defined in `config/development.yaml` (Postgres on host port **8090** in the template).

## Documentation

Each app has its own `README.md` with run instructions and architecture notes.
