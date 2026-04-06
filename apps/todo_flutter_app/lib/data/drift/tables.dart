import 'package:drift/drift.dart';

class TodoEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text().withLength(min: 1, max: 512)();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();
}
