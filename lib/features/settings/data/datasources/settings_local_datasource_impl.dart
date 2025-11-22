import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:social_auth_task/core/error_handling/exceptions/app_exception.dart';
import 'package:social_auth_task/features/settings/data/datasources/settings_local_datasource.dart';

const String _settingsKey = 'app_settings';

@Injectable(as: SettingsLocalDataSource)
class SettingsLocalDataSourceImpl implements SettingsLocalDataSource {
  final SharedPreferences sharedPreferences;

  SettingsLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<String?> getSettings() async {
    try {
      return sharedPreferences.getString(_settingsKey);
    } catch (e) {
      throw CacheException('Failed to get settings: $e');
    }
  }

  @override
  Future<void> saveSettings(String url) async {
    try {
      await sharedPreferences.setString(_settingsKey, url);
    } catch (e) {
      throw CacheException('Failed to save settings: $e');
    }
  }
}
