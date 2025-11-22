abstract class SettingsLocalDataSource {
  Future<String?> getSettings();
  Future<void> saveSettings(String url);
}
