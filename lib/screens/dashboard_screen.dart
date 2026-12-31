import 'package:flutter/material.dart';

import '../data/sample_transactions.dart';
import '../l10n/app_localizations.dart';
import '../widgets/account_balance_card.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final income = sampleTransactions
        .where((transaction) => transaction.isIncome)
        .fold<double>(0, (total, transaction) => total + transaction.amount);
    final expenses = sampleTransactions
        .where((transaction) => !transaction.isIncome)
        .fold<double>(0, (total, transaction) => total + transaction.amount);
    final balance = 5280 + income - expenses;
    final recent = [...sampleTransactions]
      ..sort((a, b) => b.date.compareTo(a.date));

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(
          l10n.welcomeBack,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 16),
        AccountBalanceCard(balance: balance),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: SummaryCard(
                label: l10n.income,
                amount: income,
                icon: Icons.arrow_downward,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SummaryCard(
                label: l10n.expenses,
                amount: expenses,
                icon: Icons.arrow_upward,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          l10n.recentTransactions,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Column(
              children: recent
                  .take(3)
                  .map((transaction) =>
                      TransactionTile(transaction: transaction))
                  .toList(),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.sampleDataNotice,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
