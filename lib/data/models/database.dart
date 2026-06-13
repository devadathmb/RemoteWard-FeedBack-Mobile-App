import 'package:drift/drift.dart';

part 'database.g.dart';

class FeedbackEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get deviceOwner => text()(); 
  TextColumn get submitterName => text()();
  TextColumn get submitterEmail => text()();
  TextColumn get submitterContact => text()();
  TextColumn get bugDescription => text()();
  TextColumn get mediaLinks => text().nullable()(); 
  TextColumn get userDevice => text()(); 
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [FeedbackEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  @override
  int get schemaVersion => 1;
}