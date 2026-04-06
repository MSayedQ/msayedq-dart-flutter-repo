/// Environment-backed configuration for servers and tools.
final class AppConfig {
  const AppConfig({
    required this.environment,
    required this.apiBaseUrl,
  });

  final String environment;
  final String apiBaseUrl;

  /// Reads config from [environment] map (e.g. `Platform.environment`).
  factory AppConfig.fromEnvironment(Map<String, String> env) {
    final envName = env['APP_ENV'] ?? 'development';
    final apiBase =
        env['API_BASE_URL'] ?? 'http://localhost:8083';
    return AppConfig(environment: envName, apiBaseUrl: apiBase);
  }
}
