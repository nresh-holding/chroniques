import 'package:drift/drift.dart';
import 'package:mobile/core/database/connection.dart';
import 'package:mobile/core/database/dao/preferences.dao.dart';
import 'package:mobile/core/database/dao/users.dao.dart';
import 'package:mobile/core/database/tables/preferences.dart';
import 'package:mobile/core/database/tables/users.dart';

part 'app.g.dart';

@DriftDatabase(
    tables: [
        Users,
        Preferences
    ],
    daos: [
        UserDao,
        PreferenceDao,
    ],
)
class AppDatabase extends _$AppDatabase {
    AppDatabase(): super(openConnection());

    @override
    int get schemaVersion => 1;
}
