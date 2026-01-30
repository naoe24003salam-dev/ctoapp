import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/savings_goal.dart';
import '../database/database_helper.dart';

class SavingsGoalProvider extends ChangeNotifier {
  List<SavingsGoal> _goals = [];
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final Uuid _uuid = const Uuid();

  List<SavingsGoal> get goals => _goals;

  SavingsGoalProvider() {
    loadGoals();
  }

  Future<void> loadGoals() async {
    _goals = await _dbHelper.getSavingsGoals();
    notifyListeners();
  }

  Future<void> addGoal(SavingsGoal goal) async {
    final newGoal = goal.copyWith(id: _uuid.v4());
    await _dbHelper.insertSavingsGoal(newGoal);
    await loadGoals();
  }

  Future<void> updateGoal(SavingsGoal goal) async {
    await _dbHelper.updateSavingsGoal(goal);
    await loadGoals();
  }

  Future<void> deleteGoal(String id) async {
    await _dbHelper.deleteSavingsGoal(id);
    await loadGoals();
  }

  Future<void> addToGoal(String id, double amount) async {
    final goal = _goals.firstWhere((g) => g.id == id);
    final updatedGoal = goal.copyWith(
      currentAmount: goal.currentAmount + amount,
    );
    await updateGoal(updatedGoal);
  }
}
