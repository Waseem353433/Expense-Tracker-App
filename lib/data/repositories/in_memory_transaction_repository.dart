import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';

class InMemoryTransactionRepository implements TransactionRepository {
  final List<TransactionEntity> _transactions = _initialSampleData();

  static List<TransactionEntity> _initialSampleData() {
    final now = DateTime.now();
    return [
      TransactionEntity(
        id: 1,
        type: TransactionType.expense,
        amount: 2400,
        category: 'Shopping',
        date: now,
        note: 'Household items',
      ),
      TransactionEntity(
        id: 2,
        type: TransactionType.expense,
        amount: 600,
        category: 'Transport',
        date: now,
        note: 'Ride fare',
      ),
      TransactionEntity(
        id: 3,
        type: TransactionType.expense,
        amount: 1250,
        category: 'Food',
        date: now,
        note: 'Lunch',
      ),
      TransactionEntity(
        id: 4,
        type: TransactionType.income,
        amount: 65000,
        category: 'Salary',
        date: now,
        note: 'Monthly salary',
      ),
    ];
  }

  @override
  Future<List<TransactionEntity>> getAllTransactions() async {
    return List.unmodifiable(_transactions);
  }

  @override
  Future<void> addTransaction(TransactionEntity transaction) async {
    _transactions.insert(
      0,
      TransactionEntity(
        id: _transactions.length + 1,
        type: transaction.type,
        amount: transaction.amount,
        category: transaction.category,
        date: transaction.date,
        note: transaction.note,
      ),
    );
  }

  @override
  Future<void> clearAllTransactions() async {
    _transactions.clear();
  }
}
