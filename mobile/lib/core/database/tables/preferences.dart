import 'package:drift/drift.dart';

class Preferences extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  DateTimeColumn get createdAt => 
    dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => 
    dateTime().nullable()();
  
  @override
  Set<Column>? get primaryKey => {key};
}
