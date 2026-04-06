# serverpod_backend

Serverpod **3** project generated with the CLI (`server` template): API server, Dart client, and optional Flutter app. PostgreSQL is configured for development via `docker-compose.yaml` inside `serverpod_backend_server`.

## Packages

| Directory | Package |
|-----------|---------|
| `serverpod_backend_server` | API + migrations + Docker |
| `serverpod_backend_client` | Generated client |
| `serverpod_backend_flutter` | Sample Flutter app (from template) |

## Custom endpoints

- `user` — `createUser`, `getUsers`
- `todo` — `createTodo`, `getTodos`

Models are defined in `lib/src/**.spy.yaml` and persisted to PostgreSQL.

## Run (development)

1. Start Postgres:

   ```bash
   cd serverpod_backend_server
   docker compose up -d
   ```

2. Apply migrations and start the server:

   ```bash
   dart run bin/main.dart --apply-migrations
   ```

Or from monorepo root: `melos run serverpod:run`

## Code generation

After changing YAML models or endpoints:

```bash
cd serverpod_backend_server
serverpod generate
```

## Configuration

See `serverpod_backend_server/config/development.yaml` for ports and database settings. Passwords live in `config/passwords.yaml` (development defaults).
