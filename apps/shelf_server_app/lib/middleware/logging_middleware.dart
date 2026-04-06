import 'package:core/core.dart';
import 'package:shelf/shelf.dart';

Middleware loggingMiddleware(AppLogger log) {
  return (Handler inner) {
    return (Request request) async {
      final sw = Stopwatch()..start();
      try {
        final response = await inner(request);
        sw.stop();
        log.info(
          '${request.method} ${request.url} -> ${response.statusCode} (${sw.elapsedMilliseconds}ms)',
        );
        return response;
      } catch (e, st) {
        sw.stop();
        log.error('Request failed', e, st);
        rethrow;
      }
    };
  };
}
