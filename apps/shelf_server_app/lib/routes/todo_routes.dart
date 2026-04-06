import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/in_memory_store.dart';

class TodoRoutes {
  TodoRoutes(this._store);

  final InMemoryStore _store;

  Router get router {
    final r = Router();

    r.get('/', (Request request) {
      final body = {
        'ok': true,
        'data': _store.todos.map((e) => e.toJson()).toList(),
      };
      return Response.ok(jsonEncode(body), headers: _json);
    });

    r.post('/', (Request request) async {
      final payload = await request.readAsString();
      final map = jsonDecode(payload) as Map<String, dynamic>;
      final title = map['title'] as String?;
      if (title == null || title.trim().isEmpty) {
        return Response.badRequest(
          body: jsonEncode(const {'ok': false, 'error': 'title is required'}),
          headers: _json,
        );
      }
      final completed = map['completed'] as bool? ?? false;
      final todo = _store.createTodo(title: title.trim(), completed: completed);
      return Response.ok(
        jsonEncode({'ok': true, 'data': todo.toJson()}),
        headers: _json,
      );
    });

    r.put('/<id|[^/]+>', (Request request, String id) async {
      final payload = await request.readAsString();
      final map = jsonDecode(payload) as Map<String, dynamic>;
      final updated = _store.updateTodo(
        id,
        title: map['title'] as String?,
        completed: map['completed'] as bool?,
      );
      if (updated == null) {
        return Response.notFound(
          jsonEncode(const {'ok': false, 'error': 'not found'}),
          headers: _json,
        );
      }
      return Response.ok(
        jsonEncode({'ok': true, 'data': updated.toJson()}),
        headers: _json,
      );
    });

    r.delete('/<id|[^/]+>', (Request request, String id) {
      final ok = _store.deleteTodo(id);
      if (!ok) {
        return Response.notFound(
          jsonEncode(const {'ok': false, 'error': 'not found'}),
          headers: _json,
        );
      }
      return Response.ok(
        jsonEncode(const {'ok': true}),
        headers: _json,
      );
    });

    return r;
  }
}

const _json = {'Content-Type': 'application/json'};
