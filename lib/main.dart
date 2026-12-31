import 'package:flutter/material.dart';

import 'app.dart';
import 'data/transaction_store.dart';

void main() {
  runApp(RyashApp(store: TransactionStore()));
}
