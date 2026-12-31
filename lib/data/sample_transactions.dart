import 'package:flutter/material.dart';

import '../models/transaction.dart';

final sampleTransactions = <FinanceTransaction>[
  FinanceTransaction(
    titleKey: 'monthlySalary',
    categoryKey: 'income',
    amount: 4200,
    date: DateTime(2026, 12, 28),
    type: TransactionType.income,
    icon: Icons.account_balance_wallet_outlined,
  ),
  FinanceTransaction(
    titleKey: 'groceryMarket',
    categoryKey: 'shopping',
    amount: 86.45,
    date: DateTime(2026, 12, 27),
    type: TransactionType.expense,
    icon: Icons.shopping_bag_outlined,
  ),
  FinanceTransaction(
    titleKey: 'electricityBill',
    categoryKey: 'utilities',
    amount: 54.2,
    date: DateTime(2026, 12, 25),
    type: TransactionType.expense,
    icon: Icons.bolt_outlined,
  ),
  FinanceTransaction(
    titleKey: 'freelanceProject',
    categoryKey: 'income',
    amount: 650,
    date: DateTime(2026, 12, 23),
    type: TransactionType.income,
    icon: Icons.work_outline,
  ),
  FinanceTransaction(
    titleKey: 'coffeeShop',
    categoryKey: 'food',
    amount: 12.8,
    date: DateTime(2026, 12, 21),
    type: TransactionType.expense,
    icon: Icons.local_cafe_outlined,
  ),
];
