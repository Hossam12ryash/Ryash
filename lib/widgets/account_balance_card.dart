import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class AccountBalanceCard extends StatelessWidget {
  const AccountBalanceCard({super.key, required this.balance});

  final double balance;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Card(
      color: colors.primary,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.accountBalance,
              style: TextStyle(color: colors.onPrimary.withOpacity(0.8)),
            ),
            const SizedBox(height: 12),
            Text(
              '\$${balance.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: colors.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.credit_card, color: colors.onPrimary, size: 18),
                const SizedBox(width: 8),
                Text(
                  l10n.primaryAccount,
                  style: TextStyle(color: colors.onPrimary),
                ),
                const Spacer(),
                Text(
                  '•••• 2486',
                  style: TextStyle(color: colors.onPrimary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
