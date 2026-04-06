import 'dart:convert';

import 'package:shelf/shelf.dart';

Response healthHandler(Request request) {
  return Response.ok(
    jsonEncode({
      'status': 'ok',
      'service': 'shelf_server_app',
      'timestamp': DateTime.now().toUtc().toIso8601String(),
    }),
    headers: {'Content-Type': 'application/json'},
  );
}
