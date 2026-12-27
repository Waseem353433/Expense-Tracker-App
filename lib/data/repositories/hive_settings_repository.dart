import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/user_settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';

class HiveSettingsRepository implements SettingsRepository {
  static const String boxName = 'settingsBox';
  static const String _userNameKey = 'user_name';
  static const String _monthlyBudgetKey = 'monthly_budget';

  Box get _box => Hive.box(boxName);

  @override
  Future<UserSettingsEntity> getSettings() async {
    final userName = (_box.get(_userNameKey, defaultValue: '') as String);
    final monthlyBudget =
        (_box.get(_monthlyBudgetKey, defaultValue: 50000.0) as num).toDouble();
    return UserSettingsEntity(
      userName: userName,
      monthlyBudget: monthlyBudget,
    );
  }

  @override
  Future<void> saveUserName(String name) async {
    await _box.put(_userNameKey, name.trim());
  }

  @override
  Future<void> saveMonthlyBudget(double budget) async {
    await _box.put(_monthlyBudgetKey, budget);
  }

  @override
  Future<void> clearSettings() async {
    await _box.clear();
  }
}
