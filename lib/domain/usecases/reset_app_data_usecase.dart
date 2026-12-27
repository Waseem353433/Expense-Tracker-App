import '../repositories/settings_repository.dart';
import '../repositories/transaction_repository.dart';

class ResetAppDataUseCase {
  final TransactionRepository transactionRepo;
  final SettingsRepository settingsRepo;

  ResetAppDataUseCase(this.transactionRepo, this.settingsRepo);

  Future<void> call() async {
    await transactionRepo.clearAllTransactions();
    await settingsRepo.clearSettings();
  }
}
