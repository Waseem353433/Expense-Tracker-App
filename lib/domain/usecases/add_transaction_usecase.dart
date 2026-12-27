import '../entities/transaction_entity.dart';
import '../repositories/transaction_repository.dart';

class AddTransactionUseCase {
  final TransactionRepository repository;
  AddTransactionUseCase(this.repository);

  Future<void> call(TransactionEntity transaction) async {
    if (transaction.amount <= 0) {
      throw Exception('Amount must be greater than zero.');
    }
    await repository.addTransaction(transaction);
  }
}
