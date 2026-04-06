/// Lightweight structured logger for apps and servers.
final class AppLogger {
  AppLogger(this.name);

  final String name;

  void debug(String message, [Object? data]) {
    _log('DEBUG', message, data);
  }

  void info(String message, [Object? data]) {
    _log('INFO', message, data);
  }

  void warning(String message, [Object? data]) {
    _log('WARN', message, data);
  }

  void error(String message, [Object? error, StackTrace? stackTrace]) {
    // ignore: avoid_print
    print(
      '${_ts()} [$name] ERROR $message${error != null ? ' :: $error' : ''}',
    );
    if (stackTrace != null) {
      // ignore: avoid_print
      print(stackTrace);
    }
  }

  void _log(String level, String message, Object? data) {
    final suffix = data != null ? ' :: $data' : '';
    // ignore: avoid_print
    print('${_ts()} [$name] $level $message$suffix');
  }

  String _ts() => DateTime.now().toIso8601String();
}
