import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesley_ledger_mobile/core/database/app_database.dart';

void main() {
  test('persists and retrieves a ledger transaction in memory', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);

    await database
        .into(database.ledgerTransactions)
        .insert(
          LedgerTransactionsCompanion.insert(
            id: 'tx-test',
            kind: 'income',
            lineLabel: 'Test income',
            amountMinor: 125050,
            occurredOn: '2026-12-05',
          ),
        );

    final transactions = await database.getRecentTransactions();

    expect(transactions, hasLength(1));
    expect(transactions.single.id, 'tx-test');
    expect(transactions.single.amountMinor, 125050);
  });
}
