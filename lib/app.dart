import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_localizations.dart';
import 'screens/dashboard_screen.dart';
import 'screens/transactions_screen.dart';
import 'theme/app_theme.dart';

class RyashApp extends StatefulWidget {
  const RyashApp({super.key});

  @override
  State<RyashApp> createState() => _RyashAppState();
}

class _RyashAppState extends State<RyashApp> {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');
  int _selectedIndex = 0;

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
          body: IndexedStack(
            index: _selectedIndex,
            children: const [
              DashboardScreen(),
              TransactionsScreen(),
            ],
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
}
