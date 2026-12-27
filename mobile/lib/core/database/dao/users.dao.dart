import 'package:drift/drift.dart';
import 'package:mobile/core/database/app.dart';
import 'package:mobile/core/database/tables/users.dart';
import 'package:uuid/uuid.dart';

part 'users.dao.g.dart';

@DriftAccessor(tables: [Users])
class UserDao extends DatabaseAccessor<AppDatabase> 
  with _$UserDaoMixin {
  
  UserDao(super.db);

  Future<String> createUser({
    required String fullname
  }) async {
    try {
      final id = Uuid().v4();
      await into(users).insert(
        UsersCompanion.insert(
          id: id,
          fullname: fullname
        ),
      );

      return id;
    } catch (e) {
      return '';
    }
  }

  Future<User?> getUser(String id) async {
    try {
      return await (
        select(users)..where(
          (user) => user.id.equals(id)
        )
      ).getSingle();
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateUser(User user) async {
    try {
      return await update(users).replace(user);
    } catch (e) {
      return false;
    }
  }
}
