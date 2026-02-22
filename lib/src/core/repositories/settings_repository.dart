import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/database.dart';

// Provides the singleton instance of our AppDatabase
final databaseProvider = Provider<AppDatabase>((ref) {
  return AppDatabase();
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return SettingsRepository(db);
});

class SettingsRepository {
  final AppDatabase _db;

  SettingsRepository(this._db);

  Future<UserSetting?> getSettings() async {
    final query = _db.select(_db.userSettings)..limit(1);
    final results = await query.get();
    return results.isNotEmpty ? results.first : null;
  }

  Future<void> initializeDefaultSettings() async {
    final settings = await getSettings();
    if (settings == null) {
      await _db.into(_db.userSettings).insert(
            const UserSettingsCompanion(),
          );
    }
  }

  Future<void> updateThemeVibe(String themeVibe) async {
    final settings = await getSettings();
    if (settings != null) {
      await _db.update(_db.userSettings).replace(
            settings.copyWith(themeVibe: themeVibe),
          );
    }
  }

  Future<void> toggleRamadanMode(bool isRamadan) async {
    final settings = await getSettings();
    if (settings != null) {
      await _db.update(_db.userSettings).replace(
            settings.copyWith(isRamadanMode: isRamadan),
          );
    }
  }
}
