import '../entities/todo.dart';

abstract class TodoRepository {
  Future<List<Todo>> watchTodos();
  Stream<List<Todo>> observeTodos();
  Future<void> addTodo(String title);
  Future<void> toggleTodo(int id, bool completed);
  Future<void> deleteTodo(int id);
}
