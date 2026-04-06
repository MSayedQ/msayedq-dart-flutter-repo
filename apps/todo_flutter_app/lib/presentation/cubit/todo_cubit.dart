import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/todo.dart';
import '../../domain/repositories/todo_repository.dart';

class TodoState {
  const TodoState({
    this.todos = const [],
    this.isLoading = false,
    this.error,
  });

  final List<Todo> todos;
  final bool isLoading;
  final String? error;

  TodoState copyWith({
    List<Todo>? todos,
    bool? isLoading,
    String? error,
    bool clearError = false,
  }) {
    return TodoState(
      todos: todos ?? this.todos,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class TodoCubit extends Cubit<TodoState> {
  TodoCubit(this._repository) : super(const TodoState()) {
    _subscription = _repository.observeTodos().listen(
      (todos) => emit(state.copyWith(todos: todos, isLoading: false)),
    );
  }

  final TodoRepository _repository;
  late final StreamSubscription<List<Todo>> _subscription;

  Future<void> load() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final todos = await _repository.watchTodos();
      emit(state.copyWith(todos: todos, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> add(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    await _repository.addTodo(trimmed);
  }

  Future<void> toggle(Todo todo) async {
    await _repository.toggleTodo(todo.id, !todo.completed);
  }

  Future<void> remove(Todo todo) async {
    await _repository.deleteTodo(todo.id);
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
