// ignore_for_file: implicit_call_tearoffs

import 'dart:io';

import 'package:core/core.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';

import 'middleware/logging_middleware.dart';
import 'routes/health_routes.dart';
import 'routes/todo_routes.dart';
import 'routes/user_routes.dart';
import 'services/in_memory_store.dart';

/// Builds the root HTTP handler (useful for tests and `bin/server.dart`).
Handler buildHandler(InMemoryStore store, AppLogger log) {
  final router = Router()
    ..get('/health', healthHandler)
    ..mount('/todos', TodoRoutes(store).router)
    ..mount('/users', UserRoutes(store).router);

  Future<Response> dispatch(Request request) => router.call(request);

  // Pipeline chaining is intentionally non-const (middleware returns new instances).
  return Pipeline() // ignore: prefer_const_constructors
      .addMiddleware(loggingMiddleware(log))
      .addMiddleware(_cors())
      .addHandler(dispatch);
}

/// Starts the HTTP server on [address]:[port].
Future<HttpServer> startServer(
  InMemoryStore store,
  AppLogger log, {
  Object? address,
  int port = 8083,
}) {
  final handler = buildHandler(store, log);
  final bindAddress = address ?? InternetAddress.anyIPv4;
  return shelf_io.serve(handler, bindAddress, port);
}

Middleware _cors() {
  return (Handler inner) {
    return (Request request) async {
      if (request.method == 'OPTIONS') {
        return Response.ok('', headers: _corsHeaders);
      }
      final response = await inner(request);
      return response.change(headers: {...response.headers, ..._corsHeaders});
    };
  };
}

const _corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET,POST,PUT,DELETE,OPTIONS',
  'Access-Control-Allow-Headers': 'Content-Type',
};
