import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ui_kit/ui_kit.dart';

import 'data/drift/app_database.dart';
import 'data/repositories/todo_repository_impl.dart';
import 'presentation/cubit/todo_cubit.dart';
import 'presentation/screens/todo_screen.dart';

class TodoApp extends StatelessWidget {
  const TodoApp({super.key, required this.database});

  final AppDatabase database;

  @override
  Widget build(BuildContext context) {
    final repository = TodoRepositoryImpl(database);
    return BlocProvider(
      create: (_) => TodoCubit(repository)..load(),
      child: MaterialApp(
        title: 'Todo',
        theme: AppTheme.light(),
        home: const TodoScreen(),
      ),
    );
  }
}
