import 'package:flutter/material.dart';

import '../data/sample_transactions.dart';
import '../l10n/app_localizations.dart';
import '../widgets/transaction_tile.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final transactions = [...sampleTransactions]
      ..sort((a, b) => b.date.compareTo(a.date));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          l10n.transactions,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Column(
              children: transactions
                  .map((transaction) =>
                      TransactionTile(transaction: transaction))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
