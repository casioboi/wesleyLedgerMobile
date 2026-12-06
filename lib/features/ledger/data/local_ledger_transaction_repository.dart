import 'package:drift/drift.dart';

import '../../../core/database/app_database.dart';
import '../domain/ledger_transaction_entry.dart';

class LocalLedgerTransactionRepository implements LedgerTransactionRepository {
  LocalLedgerTransactionRepository(this._database);

  final AppDatabase _database;

  @override
  Future<List<LedgerTransactionEntry>> getAll() async {
    final rows =
        await (_database.select(_database.ledgerTransactions)..orderBy([
              (table) => OrderingTerm.desc(table.occurredOn),
              (table) => OrderingTerm.desc(table.createdAt),
            ]))
            .get();
    return rows.map(_fromRow).toList(growable: false);
  }

  @override
  Future<LedgerTransactionEntry?> getById(String id) async {
    final rows = await (_database.select(
      _database.ledgerTransactions,
    )..where((table) => table.id.equals(id))).get();
    if (rows.length > 1) {
      throw StateError('Multiple local transactions use ID "$id".');
    }
    return rows.isEmpty ? null : _fromRow(rows.single);
  }

  @override
  Future<void> save(LedgerTransactionEntry entry) async {
    await _database.transaction(() async {
      final matches = await (_database.select(
        _database.ledgerTransactions,
      )..where((table) => table.id.equals(entry.id))).get();
      if (matches.length > 1) {
        throw StateError(
          'Multiple local transactions use ID "${entry.id}"; refusing an ambiguous update.',
        );
      }

      final companion = _toCompanion(entry);
      if (matches.isEmpty) {
        await _database.into(_database.ledgerTransactions).insert(companion);
      } else {
        await (_database.update(
          _database.ledgerTransactions,
        )..where((table) => table.id.equals(entry.id))).write(companion);
      }
    });
  }

  LedgerTransactionEntry _fromRow(LedgerTransaction row) {
    return LedgerTransactionEntry(
      id: row.id,
      kind: LedgerTransactionKind.values.byName(row.kind),
      lineId: row.lineId,
      lineLabel: row.lineLabel,
      amountMinor: row.amountMinor,
      occurredOn: row.occurredOn,
      note: row.note,
      createdAt: row.createdAt.toUtc(),
    );
  }

  LedgerTransactionsCompanion _toCompanion(LedgerTransactionEntry entry) {
    return LedgerTransactionsCompanion.insert(
      id: entry.id,
      kind: entry.kind.name,
      lineId: Value(entry.lineId),
      lineLabel: entry.lineLabel,
      amountMinor: entry.amountMinor,
      occurredOn: entry.occurredOn,
      note: Value(entry.note),
      createdAt: Value(entry.createdAt.toUtc()),
    );
  }
}
