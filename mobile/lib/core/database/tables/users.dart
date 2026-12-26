import 'package:drift/drift.dart';

class Users extends Table {
  TextColumn get id => text()();
  TextColumn get fullname => text()();
  TextColumn get email => text().nullable()();

  DateTimeColumn get createdAt => 
    dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => 
    dateTime().nullable()();

  @override
  Set<Column>? get primaryKey => {id};
}
