import 'package:mobile/core/database/app.dart';
import 'package:mobile/core/database/dao/preferences.dao.dart';
import 'package:mobile/core/database/dao/users.dao.dart';

class DatabaseService {
  final AppDatabase database;

  DatabaseService(this.database);

  PreferenceDao get preferences => database.preferenceDao;
  UserDao get users => database.userDao;

  Future<void> close() {
    return database.close();
  }
}
