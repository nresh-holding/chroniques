import 'package:drift/drift.dart';

class Reading extends Table {
  TextColumn get id => text()();
  TextColumn get title => text()();
  DateTimeColumn get start => dateTime().nullable()();
  DateTimeColumn get end => dateTime().nullable()();

  DateTimeColumn get createdAt => 
    dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => 
    dateTime().nullable()();

  @override
  Set<Column>? get primaryKey => {id};
}
