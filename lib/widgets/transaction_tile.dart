import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/transaction.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});

  final FinanceTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final amountColor = transaction.isIncome ? colors.primary : colors.error;
    final date = MaterialLocalizations.of(context)
        .formatMediumDate(transaction.date);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: CircleAvatar(
        backgroundColor: colors.primaryContainer,
        child: Icon(
          transaction.icon,
          color: colors.onPrimaryContainer,
        ),
      ),
      title: Text(_localizedTitle(l10n, transaction.titleKey)),
      subtitle: Text(
        '${_localizedCategory(l10n, transaction.categoryKey)} · $date',
      ),
      trailing: Text(
        '${transaction.isIncome ? '+' : '-'}\$${transaction.amount.toStringAsFixed(2)}',
        style: TextStyle(color: amountColor, fontWeight: FontWeight.w600),
      ),
    );
  }

  String _localizedTitle(AppLocalizations l10n, String key) {
    return switch (key) {
      'monthlySalary' => l10n.monthlySalary,
      'groceryMarket' => l10n.groceryMarket,
      'electricityBill' => l10n.electricityBill,
      'freelanceProject' => l10n.freelanceProject,
      'coffeeShop' => l10n.coffeeShop,
      _ => key,
    };
  }

  String _localizedCategory(AppLocalizations l10n, String key) {
    return switch (key) {
      'income' => l10n.income,
      'shopping' => l10n.shopping,
      'utilities' => l10n.utilities,
      'food' => l10n.food,
      _ => key,
    };
  }
}
