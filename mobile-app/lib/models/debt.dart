import 'package:uuid/uuid.dart';

class Debt {
  final String id;
  final String customerId;
  final double amount;
  final String currency;
  final String? description;
  final DateTime? dueDate;
  final String status; // 'active', 'paid', 'overdue'
  final DateTime createdAt;

  Debt({
    String? id,
    required this.customerId,
    required this.amount,
    this.currency = 'UZS',
    this.description,
    this.dueDate,
    this.status = 'active',
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'customer_id': customerId,
      'amount': amount,
      'currency': currency,
      'description': description,
      'due_date': dueDate?.toIso8601String(),
      'status': status,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory Debt.fromMap(Map<String, dynamic> map) {
    return Debt(
      id: map['id'],
      customerId: map['customer_id'],
      amount: map['amount'],
      currency: map['currency'],
      description: map['description'],
      dueDate: map['due_date'] != null ? DateTime.parse(map['due_date']) : null,
      status: map['status'],
      createdAt: DateTime.parse(map['created_at']),
    );
  }

  Debt copyWith({
    String? customerId,
    double? amount,
    String? currency,
    String? description,
    DateTime? dueDate,
    String? status,
  }) {
    return Debt(
      id: id,
      customerId: customerId ?? this.customerId,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      status: status ?? this.status,
      createdAt: createdAt,
    );
  }
}
