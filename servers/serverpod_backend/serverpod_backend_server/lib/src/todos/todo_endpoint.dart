import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class TodoEndpoint extends Endpoint {
  Future<Todo> createTodo(
    Session session,
    String title,
    bool completed,
  ) async {
    final todo = Todo(title: title, completed: completed);
    return Todo.db.insertRow(session, todo);
  }

  Future<List<Todo>> getTodos(Session session) async {
    return Todo.db.find(session);
  }
}
