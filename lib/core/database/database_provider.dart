import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_database.dart';
import '../../features/ledger/data/local_ledger_transaction_repository.dart';
import '../../features/ledger/domain/ledger_transaction_entry.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});

final ledgerTransactionRepositoryProvider =
    Provider<LedgerTransactionRepository>((ref) {
      return LocalLedgerTransactionRepository(ref.watch(appDatabaseProvider));
    });
