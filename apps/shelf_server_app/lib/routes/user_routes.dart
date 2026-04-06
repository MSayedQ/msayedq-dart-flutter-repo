import 'dart:convert';

import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

import '../services/in_memory_store.dart';

class UserRoutes {
  UserRoutes(this._store);

  final InMemoryStore _store;

  Router get router {
    final r = Router();

    r.get('/', (Request request) {
      final body = {
        'ok': true,
        'data': _store.users.map((e) => e.toJson()).toList(),
      };
      return Response.ok(jsonEncode(body), headers: _json);
    });

    r.post('/', (Request request) async {
      final payload = await request.readAsString();
      final map = jsonDecode(payload) as Map<String, dynamic>;
      final name = map['name'] as String?;
      if (name == null || name.trim().isEmpty) {
        return Response.badRequest(
          body: jsonEncode(const {'ok': false, 'error': 'name is required'}),
          headers: _json,
        );
      }
      final email = map['email'] as String?;
      final user = _store.createUser(name: name.trim(), email: email);
      return Response.ok(
        jsonEncode({'ok': true, 'data': user.toJson()}),
        headers: _json,
      );
    });

    return r;
  }
}

const _json = {'Content-Type': 'application/json'};
