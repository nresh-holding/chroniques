
import 'package:drift/drift.dart';

class Meditation extends Table {
  TextColumn get id => text()();
  DateTimeColumn get start => dateTime()();
  DateTimeColumn get end => dateTime()();

  DateTimeColumn get createdAt => 
    dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => 
    dateTime().nullable()();

  @override
  Set<Column>? get primaryKey => {id};
}
