enum LedgerTransactionKind { income, expenditure }

abstract interface class LedgerTransactionRepository {
  Future<List<LedgerTransactionEntry>> getAll();

  Future<LedgerTransactionEntry?> getById(String id);

  Future<void> save(LedgerTransactionEntry entry);
}

class LedgerTransactionEntry {
  const LedgerTransactionEntry({
    required this.id,
    required this.kind,
    required this.lineId,
    required this.lineLabel,
    required this.amountMinor,
    required this.occurredOn,
    required this.createdAt,
    this.note,
  });

  final String id;
  final LedgerTransactionKind kind;

  /// Null only for records written before stable line IDs were stored locally.
  final String? lineId;
  final String lineLabel;
  final int amountMinor;
  final String occurredOn;
  final String? note;
  final DateTime createdAt;

  LedgerTransactionEntry copyWith({
    LedgerTransactionKind? kind,
    String? lineId,
    String? lineLabel,
    int? amountMinor,
    String? occurredOn,
    String? note,
    DateTime? createdAt,
  }) {
    return LedgerTransactionEntry(
      id: id,
      kind: kind ?? this.kind,
      lineId: lineId ?? this.lineId,
      lineLabel: lineLabel ?? this.lineLabel,
      amountMinor: amountMinor ?? this.amountMinor,
      occurredOn: occurredOn ?? this.occurredOn,
      note: note ?? this.note,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is LedgerTransactionEntry &&
          id == other.id &&
          kind == other.kind &&
          lineId == other.lineId &&
          lineLabel == other.lineLabel &&
          amountMinor == other.amountMinor &&
          occurredOn == other.occurredOn &&
          note == other.note &&
          createdAt.toUtc() == other.createdAt.toUtc();

  @override
  int get hashCode => Object.hash(
    id,
    kind,
    lineId,
    lineLabel,
    amountMinor,
    occurredOn,
    note,
    createdAt.toUtc(),
  );
}
