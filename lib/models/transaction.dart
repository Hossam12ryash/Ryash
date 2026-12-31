import 'package:flutter/material.dart';

enum TransactionType { income, expense }

class FinanceTransaction {
  const FinanceTransaction({
    required this.titleKey,
    required this.categoryKey,
    required this.amount,
    required this.date,
    required this.type,
    required this.icon,
  });

  final String titleKey;
  final String categoryKey;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final IconData icon;

  bool get isIncome => type == TransactionType.income;
}
