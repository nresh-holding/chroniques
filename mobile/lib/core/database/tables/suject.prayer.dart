import 'package:drift/drift.dart';

class SujectPrayer extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get suject => text()();
  TextColumn get reference => text()();

  DateTimeColumn get createdAt => 
    dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt => 
    dateTime().nullable()();
  
  DateTimeColumn get finishAt => 
    dateTime().nullable()();
}
