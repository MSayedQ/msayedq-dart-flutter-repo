# shelf_server_app

Shelf HTTP server exposing JSON REST endpoints for demos and for the Jaspr app.

## Routes

| Method | Path | Description |
|--------|------|-------------|
| `GET` | `/health` | Liveness JSON |
| `GET` `/` `POST` `/` `PUT` `/<id>` `DELETE` `/<id>` | `/todos` | List / create / update / delete todos (in-memory) |
| `GET` `/` `POST` `/` | `/users` | List / create users (in-memory) |

## Run

```bash
cd apps/shelf_server_app
dart run bin/server.dart
```

Default port **8083** (`PORT` env overrides). CORS is enabled for local development.

## Structure

- `lib/server.dart` — composes middleware and routes
- `lib/routes/` — HTTP handlers
- `lib/services/` — in-memory store
- `lib/middleware/` — request logging

## Tests

```bash
cd apps/shelf_server_app
dart test
```
