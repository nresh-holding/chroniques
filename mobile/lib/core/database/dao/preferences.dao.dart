import 'package:drift/drift.dart';
import 'package:mobile/core/database/app.dart';
import 'package:mobile/core/database/tables/preferences.dart';

part 'preferences.dao.g.dart';

@DriftAccessor(tables: [Preferences])
class PreferenceDao extends DatabaseAccessor<AppDatabase>
  with _$PreferenceDaoMixin {

  PreferenceDao(super.db);

  Future<void> save(String key, String value) {
    try {
      return into(preferences).insertOnConflictUpdate(
        PreferencesCompanion.insert(
          key: key,
          value: value
        ),
      );
    } catch (e) {
      return Future<void>.value();
    }
  }

  Future<Preference?> getValue(String key) async {
    try {
      return await (select(preferences)
        ..where((table) => table.key.equals(key))
        ).getSingle();
    } catch (e) {
      return null;
    }
  }

  Stream<List<Preference>> all() {
    return select(preferences).watch();
  }

  Future<int> deleteValue(String key) {
    return (delete(preferences)
      ..where((table) => table.key.equals(key))).go();
  }
}
