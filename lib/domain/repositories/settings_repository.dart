import '../entities/user_settings_entity.dart';

abstract class SettingsRepository {
  Future<UserSettingsEntity> getSettings();
  Future<void> saveUserName(String name);
  Future<void> saveMonthlyBudget(double budget);
  Future<void> clearSettings();
}
