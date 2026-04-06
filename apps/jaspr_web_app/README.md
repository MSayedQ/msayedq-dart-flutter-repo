# jaspr_web_app

[Jaspr](https://jaspr.site) **server**-mode app with multi-page routing: **Home** and **Todos**. The Todos page fetches JSON from the Shelf API (`GET /todos/`).

## Prerequisites

- Shelf server running (default `http://localhost:8083`), see `apps/shelf_server_app`
- Dart **3.10+** (Jaspr dot-shorthands)

## Run

Install the CLI once:

```bash
dart pub global activate jaspr_cli
```

Then:

```bash
cd apps/jaspr_web_app
jaspr serve
```

Or from the monorepo root:

```bash
melos run jaspr:run
```

## Configure API base URL

Override the Shelf URL at build time:

```bash
jaspr serve --dart-define=SHELF_BASE_URL=http://127.0.0.1:8083
```
