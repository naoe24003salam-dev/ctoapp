import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'BalanceFlow';
  static const String appVersion = '1.0.0';

  static const List<String> currencies = [
    'USD - \$',
    'EUR - €',
    'GBP - £',
    'JPY - ¥',
    'INR - ₹',
    'AUD - A\$',
    'CAD - C\$',
    'CHF - Fr',
  ];

  static const List<String> periods = [
    'Daily',
    'Weekly',
    'Monthly',
    'Yearly',
  ];

  static const List<String> frequencies = [
    'Daily',
    'Weekly',
    'Bi-Weekly',
    'Monthly',
    'Quarterly',
    'Yearly',
  ];
}

class CategoryData {
  static const Map<String, CategoryInfo> expenseCategories = {
    'Food & Dining': CategoryInfo(
      icon: Icons.restaurant,
      color: Color(0xFFFF6B6B),
    ),
    'Shopping': CategoryInfo(
      icon: Icons.shopping_bag,
      color: Color(0xFFFFD93D),
    ),
    'Transportation': CategoryInfo(
      icon: Icons.directions_car,
      color: Color(0xFF4ECDC4),
    ),
    'Bills & Utilities': CategoryInfo(
      icon: Icons.receipt,
      color: Color(0xFF95E1D3),
    ),
    'Entertainment': CategoryInfo(
      icon: Icons.movie,
      color: Color(0xFFF38181),
    ),
    'Healthcare': CategoryInfo(
      icon: Icons.medical_services,
      color: Color(0xFFAA96DA),
    ),
    'Education': CategoryInfo(
      icon: Icons.school,
      color: Color(0xFF6BCB77),
    ),
    'Personal Care': CategoryInfo(
      icon: Icons.spa,
      color: Color(0xFFFFD4E5),
    ),
    'Travel': CategoryInfo(
      icon: Icons.flight,
      color: Color(0xFF89CFF0),
    ),
    'Insurance': CategoryInfo(
      icon: Icons.shield,
      color: Color(0xFFB4A7D6),
    ),
    'Other': CategoryInfo(
      icon: Icons.category,
      color: Color(0xFF9E9E9E),
    ),
  };

  static const Map<String, CategoryInfo> incomeCategories = {
    'Salary': CategoryInfo(
      icon: Icons.attach_money,
      color: Color(0xFF4CAF50),
    ),
    'Business': CategoryInfo(
      icon: Icons.business,
      color: Color(0xFF2196F3),
    ),
    'Investment': CategoryInfo(
      icon: Icons.trending_up,
      color: Color(0xFF00BCD4),
    ),
    'Freelance': CategoryInfo(
      icon: Icons.work,
      color: Color(0xFF9C27B0),
    ),
    'Gift': CategoryInfo(
      icon: Icons.card_giftcard,
      color: Color(0xFFE91E63),
    ),
    'Other Income': CategoryInfo(
      icon: Icons.account_balance_wallet,
      color: Color(0xFF607D8B),
    ),
  };

  static CategoryInfo getCategoryInfo(String category, String type) {
    if (type == 'expense') {
      return expenseCategories[category] ?? const CategoryInfo(
        icon: Icons.category,
        color: Color(0xFF9E9E9E),
      );
    } else {
      return incomeCategories[category] ?? const CategoryInfo(
        icon: Icons.account_balance_wallet,
        color: Color(0xFF4CAF50),
      );
    }
  }

  static List<String> getCategories(String type) {
    if (type == 'expense') {
      return expenseCategories.keys.toList();
    } else {
      return incomeCategories.keys.toList();
    }
  }
}

class CategoryInfo {
  final IconData icon;
  final Color color;

  const CategoryInfo({
    required this.icon,
    required this.color,
  });
}
