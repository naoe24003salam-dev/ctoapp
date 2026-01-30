import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/budget.dart';
import '../database/database_helper.dart';

class BudgetProvider extends ChangeNotifier {
  List<Budget> _budgets = [];
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final Uuid _uuid = const Uuid();

  List<Budget> get budgets => _budgets;

  BudgetProvider() {
    loadBudgets();
  }

  Future<void> loadBudgets() async {
    _budgets = await _dbHelper.getBudgets();
    notifyListeners();
  }

  Future<void> addBudget(Budget budget) async {
    final newBudget = Budget(
      id: _uuid.v4(),
      category: budget.category,
      amount: budget.amount,
      period: budget.period,
      startDate: budget.startDate,
      endDate: budget.endDate,
    );
    await _dbHelper.insertBudget(newBudget);
    await loadBudgets();
  }

  Future<void> updateBudget(Budget budget) async {
    await _dbHelper.updateBudget(budget);
    await loadBudgets();
  }

  Future<void> deleteBudget(String id) async {
    await _dbHelper.deleteBudget(id);
    await loadBudgets();
  }

  Budget? getBudgetByCategory(String category) {
    try {
      return _budgets.firstWhere((b) => b.category == category);
    } catch (e) {
      return null;
    }
  }

  double getBudgetProgress(String category, double spent) {
    final budget = getBudgetByCategory(category);
    if (budget == null || budget.amount == 0) return 0;
    return (spent / budget.amount).clamp(0.0, 1.0);
  }
}
