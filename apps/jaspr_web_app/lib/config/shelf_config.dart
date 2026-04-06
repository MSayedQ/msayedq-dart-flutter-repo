/// Base URL for the Shelf REST API (override with `--dart-define=SHELF_BASE_URL=...`).
String shelfBaseUrl() {
  const base = String.fromEnvironment(
    'SHELF_BASE_URL',
    defaultValue: 'http://localhost:8083',
  );
  return base;
}
