import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/transaction.dart';

class TransactionStore {
  static const _storageKey = 'transactions';

  Future<List<FinanceTransaction>> load() async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = preferences.getString(_storageKey);
    if (encoded == null) return [];

    final decoded = jsonDecode(encoded) as List<dynamic>;
    return decoded
        .map((entry) => FinanceTransaction.fromJson(
              Map<String, dynamic>.from(entry as Map),
            ))
        .toList();
  }

  Future<void> save(List<FinanceTransaction> transactions) async {
    final preferences = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      transactions.map((transaction) => transaction.toJson()).toList(),
    );
    if (!await preferences.setString(_storageKey, encoded)) {
      throw Exception('Could not save transactions on this device.');
    }
  }
}
