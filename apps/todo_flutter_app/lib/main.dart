import 'package:flutter/material.dart';

import 'app.dart';
import 'data/drift/app_database.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final database = AppDatabase();
  runApp(TodoApp(database: database));
}
