import '../entities/user_settings_entity.dart';
import '../repositories/settings_repository.dart';

class ManageSettingsUseCase {
  final SettingsRepository repository;
  ManageSettingsUseCase(this.repository);

  Future<UserSettingsEntity> getSettings() => repository.getSettings();
  Future<void> updateName(String name) => repository.saveUserName(name);
  Future<void> updateBudget(double budget) => repository.saveMonthlyBudget(budget);
}
