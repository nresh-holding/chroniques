import 'package:drift/drift.dart';

class Prayer extends Table {
  TextColumn get id => text()();
  // choices : SEUL, CONJOINT, FRERES
  TextColumn get title => text()();
  // h, min
  TextColumn get unit => text()();
  IntColumn get time => integer()();

  DateTimeColumn get createdAt => 
    dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => 
    dateTime().nullable()();
  
  @override
  Set<Column>? get primaryKey => {id};
}