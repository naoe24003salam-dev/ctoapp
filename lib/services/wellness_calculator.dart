import '../models/transaction.dart';
import '../models/budget.dart';

class WellnessCalculator {
  static double calculateWellnessScore({
    required List<FinanceTransaction> transactions,
    required List<Budget> budgets,
    required DateTime month,
  }) {
    double spendingEfficiencyScore = _calculateSpendingEfficiency(transactions, month);
    double savingsRateScore = _calculateSavingsRate(transactions, month);
    double budgetAdherenceScore = _calculateBudgetAdherence(transactions, budgets, month);
    double consistencyScore = _calculateConsistency(transactions, month);

    double totalScore = (spendingEfficiencyScore * 0.25) +
        (savingsRateScore * 0.35) +
        (budgetAdherenceScore * 0.25) +
        (consistencyScore * 0.15);

    return (totalScore * 100).clamp(0, 100);
  }

  static double _calculateSpendingEfficiency(List<FinanceTransaction> transactions, DateTime month) {
    final monthTransactions = transactions.where((t) {
      return t.date.year == month.year && t.date.month == month.month;
    }).toList();

    if (monthTransactions.isEmpty) return 0.5;

    final expenses = monthTransactions.where((t) => t.type == 'expense').toList();
    final totalExpense = expenses.fold(0.0, (sum, t) => sum + t.amount);

    if (totalExpense == 0) return 1.0;

    final essentialCategories = ['Food & Dining', 'Bills & Utilities', 'Healthcare', 'Transportation'];
    final essentialExpense = expenses
        .where((t) => essentialCategories.contains(t.category))
        .fold(0.0, (sum, t) => sum + t.amount);

    final essentialRatio = essentialExpense / totalExpense;
    return essentialRatio.clamp(0.0, 1.0);
  }

  static double _calculateSavingsRate(List<FinanceTransaction> transactions, DateTime month) {
    final monthTransactions = transactions.where((t) {
      return t.date.year == month.year && t.date.month == month.month;
    }).toList();

    final income = monthTransactions
        .where((t) => t.type == 'income')
        .fold(0.0, (sum, t) => sum + t.amount);

    final expense = monthTransactions
        .where((t) => t.type == 'expense')
        .fold(0.0, (sum, t) => sum + t.amount);

    if (income == 0) return 0.0;

    final savingsRate = ((income - expense) / income).clamp(0.0, 1.0);
    return savingsRate;
  }

  static double _calculateBudgetAdherence(
      List<FinanceTransaction> transactions, List<Budget> budgets, DateTime month) {
    if (budgets.isEmpty) return 0.5;

    final monthTransactions = transactions.where((t) {
      return t.date.year == month.year &&
          t.date.month == month.month &&
          t.type == 'expense';
    }).toList();

    Map<String, double> categorySpending = {};
    for (var t in monthTransactions) {
      categorySpending[t.category] = (categorySpending[t.category] ?? 0) + t.amount;
    }

    int withinBudgetCount = 0;
    for (var budget in budgets) {
      final spent = categorySpending[budget.category] ?? 0;
      if (spent <= budget.amount) {
        withinBudgetCount++;
      }
    }

    return withinBudgetCount / budgets.length;
  }

  static double _calculateConsistency(List<FinanceTransaction> transactions, DateTime month) {
    final lastThreeMonths = List.generate(3, (i) {
      return DateTime(month.year, month.month - i, 1);
    });

    List<double> monthlyExpenses = [];
    for (var m in lastThreeMonths) {
      final expense = transactions
          .where((t) =>
              t.date.year == m.year &&
              t.date.month == m.month &&
              t.type == 'expense')
          .fold(0.0, (sum, t) => sum + t.amount);
      monthlyExpenses.add(expense);
    }

    if (monthlyExpenses.length < 2) return 0.5;

    final avg = monthlyExpenses.reduce((a, b) => a + b) / monthlyExpenses.length;
    if (avg == 0) return 1.0;

    final variance = monthlyExpenses.map((e) => (e - avg).abs()).reduce((a, b) => a + b) / monthlyExpenses.length;
    final consistency = 1 - (variance / avg).clamp(0.0, 1.0);

    return consistency;
  }

  static String getScoreDescription(double score) {
    if (score >= 90) return 'Excellent';
    if (score >= 75) return 'Very Good';
    if (score >= 60) return 'Good';
    if (score >= 45) return 'Fair';
    if (score >= 30) return 'Needs Improvement';
    return 'Critical';
  }

  static String getScoreAdvice(double score) {
    if (score >= 90) {
      return 'Your financial health is outstanding! Keep up the great work.';
    } else if (score >= 75) {
      return 'You\'re doing great! Minor adjustments can help you reach excellence.';
    } else if (score >= 60) {
      return 'Good progress! Focus on increasing your savings rate.';
    } else if (score >= 45) {
      return 'Consider reviewing your spending habits and setting stricter budgets.';
    } else if (score >= 30) {
      return 'Your finances need attention. Start tracking expenses more carefully.';
    } else {
      return 'Immediate action required. Review all expenses and create a budget plan.';
    }
  }
}
