import 'package:flutter/material.dart';

enum TransactionType { income, expense }

class FinanceTransaction {
  const FinanceTransaction({
    required this.title,
    required this.categoryKey,
    required this.amount,
    required this.date,
    required this.type,
  });

  final String title;
  final String categoryKey;
  final double amount;
  final DateTime date;
  final TransactionType type;

  bool get isIncome => type == TransactionType.income;

  IconData get icon => isIncome ? Icons.south_west : Icons.north_east;

  Map<String, Object> toJson() => {
        'title': title,
        'categoryKey': categoryKey,
        'amount': amount,
        'date': date.toIso8601String(),
        'type': type.name,
      };

  factory FinanceTransaction.fromJson(Map<String, dynamic> json) {
    final type = TransactionType.values.firstWhere(
      (value) => value.name == json['type'],
    );
    final amount = (json['amount'] as num).toDouble();
    if (amount <= 0) {
      throw const FormatException('Transaction amount must be positive.');
    }

    return FinanceTransaction(
      title: json['title'] as String,
      categoryKey: json['categoryKey'] as String,
      amount: amount,
      date: DateTime.parse(json['date'] as String),
      type: type,
    );
  }
}
