import 'package:shared/shared.dart';
import 'package:uuid/uuid.dart';

/// Simple in-memory storage for demo REST handlers.
class InMemoryStore {
  final _users = <String, UserModel>{};
  final _todos = <String, TodoModel>{};
  final _uuid = const Uuid();

  List<UserModel> get users => _users.values.toList();

  List<TodoModel> get todos => _todos.values.toList();

  UserModel createUser({required String name, String? email}) {
    final user = UserModel(id: _uuid.v4(), name: name, email: email);
    _users[user.id] = user;
    return user;
  }

  TodoModel createTodo({required String title, bool completed = false}) {
    final todo = TodoModel(
      id: _uuid.v4(),
      title: title,
      completed: completed,
    );
    _todos[todo.id] = todo;
    return todo;
  }

  TodoModel? updateTodo(String id, {String? title, bool? completed}) {
    final existing = _todos[id];
    if (existing == null) return null;
    final next = TodoModel(
      id: existing.id,
      title: title ?? existing.title,
      completed: completed ?? existing.completed,
    );
    _todos[id] = next;
    return next;
  }

  bool deleteTodo(String id) => _todos.remove(id) != null;
}
