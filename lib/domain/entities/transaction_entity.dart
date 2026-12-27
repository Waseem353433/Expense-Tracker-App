enum TransactionType { expense, income }

class TransactionEntity {
  final int? id;
  final TransactionType type;
  final double amount;
  final String category;
  final DateTime date;
  final String note;

  const TransactionEntity({
    this.id,
    required this.type,
    required this.amount,
    required this.category,
    required this.date,
    required this.note,
  });
}
