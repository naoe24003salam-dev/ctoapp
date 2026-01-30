class FinanceTransaction {
  final String? id;
  final double amount;
  final String category;
  final String type;
  final DateTime date;
  final String? notes;
  final bool isRecurring;
  final String? recurringFrequency;

  FinanceTransaction({
    this.id,
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
    this.notes,
    this.isRecurring = false,
    this.recurringFrequency,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'amount': amount,
      'category': category,
      'type': type,
      'date': date.toIso8601String(),
      'notes': notes,
      'isRecurring': isRecurring ? 1 : 0,
      'recurringFrequency': recurringFrequency,
    };
  }

  factory FinanceTransaction.fromMap(Map<String, dynamic> map) {
    return FinanceTransaction(
      id: map['id'],
      amount: map['amount'],
      category: map['category'],
      type: map['type'],
      date: DateTime.parse(map['date']),
      notes: map['notes'],
      isRecurring: map['isRecurring'] == 1,
      recurringFrequency: map['recurringFrequency'],
    );
  }

  FinanceTransaction copyWith({
    String? id,
    double? amount,
    String? category,
    String? type,
    DateTime? date,
    String? notes,
    bool? isRecurring,
    String? recurringFrequency,
  }) {
    return FinanceTransaction(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      type: type ?? this.type,
      date: date ?? this.date,
      notes: notes ?? this.notes,
      isRecurring: isRecurring ?? this.isRecurring,
      recurringFrequency: recurringFrequency ?? this.recurringFrequency,
    );
  }
}
