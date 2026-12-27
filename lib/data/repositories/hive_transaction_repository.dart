import 'package:hive_flutter/hive_flutter.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/transaction_repository.dart';

class HiveTransactionRepository implements TransactionRepository {
  static const String boxName = 'transactionsBox';

  Box get _box => Hive.box(boxName);

  Map<String, dynamic> _toMap(TransactionEntity tx, int id) {
    return {
      'id': id,
      'type': tx.type == TransactionType.income ? 'income' : 'expense',
      'amount': tx.amount,
      'category': tx.category,
      'date': tx.date.toIso8601String(),
      'note': tx.note,
    };
  }

  TransactionEntity _fromMap(Map<dynamic, dynamic> map, int fallbackId) {
    final typeStr = (map['type'] ?? 'expense') as String;
    return TransactionEntity(
      id: (map['id'] as num?)?.toInt() ?? fallbackId,
      type: typeStr == 'income'
          ? TransactionType.income
          : TransactionType.expense,
      amount: (map['amount'] as num).toDouble(),
      category: (map['category'] ?? 'Other') as String,
      date: DateTime.tryParse((map['date'] ?? '') as String) ?? DateTime.now(),
      note: (map['note'] ?? '') as String,
    );
  }

  @override
  Future<List<TransactionEntity>> getAllTransactions() async {
    final List<TransactionEntity> items = [];
    for (final key in _box.keys) {
      final raw = _box.get(key);
      if (raw is Map) {
        final fallbackId = key is int ? key + 1 : items.length + 1;
        items.add(_fromMap(raw, fallbackId));
      }
    }

    // Newest first
    items.sort((a, b) => (b.id ?? 0).compareTo(a.id ?? 0));
    return items;
  }

  @override
  Future<void> addTransaction(TransactionEntity transaction) async {
    int maxId = 0;
    for (final raw in _box.values) {
      if (raw is Map && raw['id'] is num) {
        final current = (raw['id'] as num).toInt();
        if (current > maxId) maxId = current;
      }
    }
    final nextId = maxId + 1;
    await _box.add(_toMap(transaction, nextId));
  }

  @override
  Future<void> clearAllTransactions() async {
    await _box.clear();
  }
}
