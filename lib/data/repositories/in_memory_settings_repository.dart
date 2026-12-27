import '../../domain/entities/user_settings_entity.dart';
import '../../domain/repositories/settings_repository.dart';

class InMemorySettingsRepository implements SettingsRepository {
  String _userName = '';
  double _monthlyBudget = 50000.0;

  @override
  Future<UserSettingsEntity> getSettings() async {
    return UserSettingsEntity(
      userName: _userName,
      monthlyBudget: _monthlyBudget,
    );
  }

  @override
  Future<void> saveUserName(String name) async {
    _userName = name;
  }

  @override
  Future<void> saveMonthlyBudget(double budget) async {
    _monthlyBudget = budget;
  }

  @override
  Future<void> clearSettings() async {
    _userName = '';
    _monthlyBudget = 50000.0;
  }
}
