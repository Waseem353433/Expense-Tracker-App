import 'package:flutter/material.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/user_settings_entity.dart';
import '../../domain/usecases/add_transaction_usecase.dart';
import '../../domain/usecases/get_transactions_usecase.dart';
import '../../domain/usecases/manage_settings_usecase.dart';
import '../../domain/usecases/reset_app_data_usecase.dart';

class SpendWiseProvider extends ChangeNotifier {
  final GetTransactionsUseCase getTransactionsUseCase;
  final AddTransactionUseCase addTransactionUseCase;
  final ManageSettingsUseCase manageSettingsUseCase;
  final ResetAppDataUseCase resetAppDataUseCase;

  SpendWiseProvider({
    required this.getTransactionsUseCase,
    required this.addTransactionUseCase,
    required this.manageSettingsUseCase,
    required this.resetAppDataUseCase,
  });

  List<TransactionEntity> _transactions = [];
  UserSettingsEntity _settings =
      const UserSettingsEntity(userName: '', monthlyBudget: 50000);
  bool _isLoading = true;
  int _currentTabIndex = 0;

  List<TransactionEntity> get transactions => _transactions;
  UserSettingsEntity get settings => _settings;
  bool get isLoading => _isLoading;
  int get currentTabIndex => _currentTabIndex;

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }

  Future<void> initializeApp() async {
    _isLoading = true;
    notifyListeners();
    _settings = await manageSettingsUseCase.getSettings();
    _transactions = await getTransactionsUseCase();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> saveName(String name) async {
    await manageSettingsUseCase.updateName(name.trim());
    _settings = await manageSettingsUseCase.getSettings();
    notifyListeners();
  }

  Future<void> updateMonthlyBudget(double budget) async {
    await manageSettingsUseCase.updateBudget(budget);
    _settings = await manageSettingsUseCase.getSettings();
    notifyListeners();
  }

  Future<void> addTransaction(TransactionEntity tx) async {
    await addTransactionUseCase(tx);
    _transactions = await getTransactionsUseCase();
    _currentTabIndex = 0;
    notifyListeners();
  }

  Future<void> resetAllData() async {
    await resetAppDataUseCase();
    _transactions = [];
    _settings = const UserSettingsEntity(userName: '', monthlyBudget: 50000);
    _currentTabIndex = 0;
    notifyListeners();
  }

  double get totalIncome => _transactions
      .where((t) => t.type == TransactionType.income)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpenses => _transactions
      .where((t) => t.type == TransactionType.expense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalBalance => totalIncome - totalExpenses;

  double get currentMonthExpenses {
    final now = DateTime.now();
    return _transactions
        .where((t) =>
            t.type == TransactionType.expense &&
            t.date.month == now.month &&
            t.date.year == now.year)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  Map<String, double> get currentMonthExpensesByCategory {
    final now = DateTime.now();
    final Map<String, double> grouped = {};
    for (final tx in _transactions) {
      if (tx.type == TransactionType.expense &&
          tx.date.month == now.month &&
          tx.date.year == now.year) {
        grouped[tx.category] = (grouped[tx.category] ?? 0) + tx.amount;
      }
    }
    return grouped;
  }

  List<double> get weeklySpending {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final List<double> daily = [0, 0, 0, 0, 0, 0, 0];

    for (final tx in _transactions) {
      if (tx.type == TransactionType.expense) {
        final diff = DateTime(tx.date.year, tx.date.month, tx.date.day)
            .difference(DateTime(
                startOfWeek.year, startOfWeek.month, startOfWeek.day))
            .inDays;
        if (diff >= 0 && diff < 7) {
          daily[diff] += tx.amount;
        }
      }
    }
    return daily;
  }
}
