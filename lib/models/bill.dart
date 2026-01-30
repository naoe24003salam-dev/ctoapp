class Bill {
  final String? id;
  final String name;
  final double amount;
  final DateTime dueDate;
  final String frequency;
  final String category;
  final bool isPaid;
  final String? notes;

  Bill({
    this.id,
    required this.name,
    required this.amount,
    required this.dueDate,
    required this.frequency,
    required this.category,
    this.isPaid = false,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'dueDate': dueDate.toIso8601String(),
      'frequency': frequency,
      'category': category,
      'isPaid': isPaid ? 1 : 0,
      'notes': notes,
    };
  }

  factory Bill.fromMap(Map<String, dynamic> map) {
    return Bill(
      id: map['id'],
      name: map['name'],
      amount: map['amount'],
      dueDate: DateTime.parse(map['dueDate']),
      frequency: map['frequency'],
      category: map['category'],
      isPaid: map['isPaid'] == 1,
      notes: map['notes'],
    );
  }

  Bill copyWith({
    String? id,
    String? name,
    double? amount,
    DateTime? dueDate,
    String? frequency,
    String? category,
    bool? isPaid,
    String? notes,
  }) {
    return Bill(
      id: id ?? this.id,
      name: name ?? this.name,
      amount: amount ?? this.amount,
      dueDate: dueDate ?? this.dueDate,
      frequency: frequency ?? this.frequency,
      category: category ?? this.category,
      isPaid: isPaid ?? this.isPaid,
      notes: notes ?? this.notes,
    );
  }
}
