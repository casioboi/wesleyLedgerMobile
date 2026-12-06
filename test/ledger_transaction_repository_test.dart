import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesley_ledger_mobile/core/database/app_database.dart';
import 'package:wesley_ledger_mobile/features/ledger/data/local_ledger_transaction_repository.dart';
import 'package:wesley_ledger_mobile/features/ledger/domain/ledger_transaction_entry.dart';

void main() {
  test(
    'saves and reads transactions with integer pesewas and stable line IDs',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final repository = LocalLedgerTransactionRepository(database);
      final entry = LedgerTransactionEntry(
        id: 'tx-1',
        kind: LedgerTransactionKind.income,
        lineId: 'i1-1',
        lineLabel: 'Sunday collections',
        amountMinor: 12505,
        occurredOn: '2026-12-06',
        note: 'Morning service',
        createdAt: DateTime.utc(2026, 12, 6),
      );

      await repository.save(entry);
      final loaded = await repository.getById('tx-1');

      expect(loaded, entry);
    },
  );

  test(
    'updating an existing ID replaces it without adding a duplicate',
    () async {
      final database = AppDatabase(NativeDatabase.memory());
      addTearDown(database.close);
      final repository = LocalLedgerTransactionRepository(database);
      final original = LedgerTransactionEntry(
        id: 'tx-1',
        kind: LedgerTransactionKind.income,
        lineId: 'i1-1',
        lineLabel: 'Sunday collections',
        amountMinor: 100,
        occurredOn: '2026-12-06',
        createdAt: DateTime.utc(2026, 12, 6),
      );
      final edited = original.copyWith(amountMinor: 250, note: 'Corrected');

      await repository.save(original);
      await repository.save(edited);

      expect(await repository.getAll(), [edited]);
    },
  );

  test('v1 rows survive migration without inventing a line ID', () async {
    final database = AppDatabase(
      NativeDatabase.memory(
        setup: (rawDatabase) {
          rawDatabase.execute('''
            CREATE TABLE ledger_transactions (
              id TEXT NOT NULL,
              kind TEXT NOT NULL,
              line_label TEXT NOT NULL,
              amount_minor INTEGER NOT NULL,
              occurred_on TEXT NOT NULL,
              note TEXT,
              created_at INTEGER NOT NULL DEFAULT (CAST(strftime('%s','now') AS INTEGER))
            )
          ''');
          rawDatabase.execute('''
            INSERT INTO ledger_transactions
              (id, kind, line_label, amount_minor, occurred_on, created_at)
            VALUES ('legacy-1', 'income', 'Old collection line', 701, '2026-12-01', 1796083200)
          ''');
          rawDatabase.execute('PRAGMA user_version = 1');
        },
      ),
    );
    addTearDown(database.close);
    final repository = LocalLedgerTransactionRepository(database);

    final loaded = await repository.getById('legacy-1');

    expect(loaded?.lineId, isNull);
    expect(loaded?.lineLabel, 'Old collection line');
    expect(loaded?.amountMinor, 701);
    expect(loaded?.occurredOn, '2026-12-01');
  });
}
