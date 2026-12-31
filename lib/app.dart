import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data/transaction_store.dart';
import 'l10n/app_localizations.dart';
import 'models/transaction.dart';
import 'screens/dashboard_screen.dart';
import 'screens/transactions_screen.dart';
import 'theme/app_theme.dart';

class RyashApp extends StatefulWidget {
  const RyashApp({super.key, required this.store});

  final TransactionStore store;

  @override
  State<RyashApp> createState() => _RyashAppState();
}

class _RyashAppState extends State<RyashApp> {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');
  int _selectedIndex = 0;
  List<FinanceTransaction> _transactions = [];
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    try {
      final transactions = await widget.store.load();
      if (!mounted) return;
      setState(() {
        _transactions = transactions;
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loadError = error;
        _isLoading = false;
      });
    }
  }

  Future<void> _addTransaction(FinanceTransaction transaction) async {
    final updatedTransactions = [..._transactions, transaction];
    await widget.store.save(updatedTransactions);
    if (!mounted) return;
    setState(() => _transactions = updatedTransactions);
  }

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _changeLocale(Locale? locale) {
    if (locale == null) return;
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('ar'),
        Locale('ru'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      home: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text(AppLocalizations.of(context)!.appTitle),
            actions: [
              DropdownButtonHideUnderline(
                child: DropdownButton<Locale>(
                  value: _locale,
                  icon: const Icon(Icons.language),
                  onChanged: _changeLocale,
                  items: const [
                    DropdownMenuItem(
                      value: Locale('en'),
                      child: Text('EN'),
                    ),
                    DropdownMenuItem(
                      value: Locale('ar'),
                      child: Text('ع'),
                    ),
                    DropdownMenuItem(
                      value: Locale('ru'),
                      child: Text('РУ'),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: _themeMode == ThemeMode.light
                    ? AppLocalizations.of(context)!.switchToDarkTheme
                    : AppLocalizations.of(context)!.switchToLightTheme,
                onPressed: _toggleTheme,
                icon: Icon(
                  _themeMode == ThemeMode.light
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                ),
              ),
            ],
          ),
          body: _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _loadError != null
                  ? Center(child: Text(AppLocalizations.of(context)!.loadError))
                  : IndexedStack(
                      index: _selectedIndex,
                      children: [
                        DashboardScreen(transactions: _transactions),
                        TransactionsScreen(transactions: _transactions),
                      ],
                    ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: _isLoading || _loadError != null
                ? null
                : () => _showAddTransactionDialog(context),
            icon: const Icon(Icons.add),
            label: Text(AppLocalizations.of(context)!.addTransaction),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) {
              setState(() => _selectedIndex = index);
            },
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.dashboard_outlined),
                selectedIcon: const Icon(Icons.dashboard),
                label: AppLocalizations.of(context)!.dashboard,
              ),
              NavigationDestination(
                icon: const Icon(Icons.receipt_long_outlined),
                selectedIcon: const Icon(Icons.receipt_long),
                label: AppLocalizations.of(context)!.transactions,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showAddTransactionDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final titleController = TextEditingController();
    final amountController = TextEditingController();
    var type = TransactionType.expense;
    final transaction = await showDialog<FinanceTransaction>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Text(l10n.addTransaction),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SegmentedButton<TransactionType>(
                  segments: [
                    ButtonSegment(
                      value: TransactionType.income,
                      label: Text(l10n.income),
                      icon: const Icon(Icons.south_west),
                    ),
                    ButtonSegment(
                      value: TransactionType.expense,
                      label: Text(l10n.expenses),
                      icon: const Icon(Icons.north_east),
                    ),
                  ],
                  selected: {type},
                  onSelectionChanged: (selection) =>
                      setDialogState(() => type = selection.first),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: titleController,
                  autofocus: true,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: l10n.transactionTitle,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: l10n.amount,
                    prefixText: '\$ ',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                final title = titleController.text.trim();
                final amount =
                    double.tryParse(amountController.text.trim());
                if (title.isEmpty || amount == null || !amount.isFinite ||
                    amount <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.enterValidTransaction)),
                  );
                  return;
                }
                Navigator.pop(
                  dialogContext,
                  FinanceTransaction(
                    title: title,
                    categoryKey:
                        type == TransactionType.income ? 'income' : 'other',
                    amount: amount,
                    date: DateTime.now(),
                    type: type,
                  ),
                );
              },
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    titleController.dispose();
    amountController.dispose();
    if (transaction == null || !mounted) return;

    try {
      await _addTransaction(transaction);
    } on Exception catch (error) {
      debugPrint('Transaction save failed: $error');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.saveError)),
      );
    }
  }
}
