import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class LedgerTransactions extends Table {
  TextColumn get id => text()();
  TextColumn get kind => text()();
  TextColumn get lineId => text().nullable()();
  TextColumn get lineLabel => text()();
  IntColumn get amountMinor => integer()();
  TextColumn get occurredOn => text()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [LedgerTransactions])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'wesley_ledger'));

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (migrator, from, to) async {
      if (from < 2) {
        await migrator.addColumn(ledgerTransactions, ledgerTransactions.lineId);
      }
    },
  );

  @override
  int get schemaVersion => 2;

  Future<List<LedgerTransaction>> getRecentTransactions({int limit = 5}) {
    return (select(ledgerTransactions)
          ..orderBy([(tbl) => OrderingTerm.desc(tbl.createdAt)])
          ..limit(limit))
        .get();
  }
}
