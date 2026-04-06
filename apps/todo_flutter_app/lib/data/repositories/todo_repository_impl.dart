import 'package:drift/drift.dart';

import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';
import '../drift/app_database.dart';

class TodoRepositoryImpl implements TodoRepository {
  TodoRepositoryImpl(this._db);

  final AppDatabase _db;

  @override
  Future<List<Todo>> watchTodos() async {
    final rows = await _db.select(_db.todoEntries).get();
    return rows.map(_mapRow).toList();
  }

  @override
  Stream<List<Todo>> observeTodos() {
    return _db.select(_db.todoEntries).watch().map(
          (rows) => rows.map(_mapRow).toList(),
        );
  }

  @override
  Future<void> addTodo(String title) async {
    await _db.into(_db.todoEntries).insert(
          TodoEntriesCompanion.insert(title: title),
        );
  }

  @override
  Future<void> toggleTodo(int id, bool completed) async {
    await (_db.update(_db.todoEntries)..where((t) => t.id.equals(id))).write(
      TodoEntriesCompanion(completed: Value(completed)),
    );
  }

  @override
  Future<void> deleteTodo(int id) async {
    await (_db.delete(_db.todoEntries)..where((t) => t.id.equals(id))).go();
  }

  Todo _mapRow(TodoEntry row) {
    return Todo(id: row.id, title: row.title, completed: row.completed);
  }
}
