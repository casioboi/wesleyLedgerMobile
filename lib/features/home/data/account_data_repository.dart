import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountTransaction {
  const AccountTransaction({
    required this.id,
    required this.kind,
    required this.lineLabel,
    required this.amountMinor,
    required this.occurredOn,
    required this.createdAt,
    this.note,
  });

  final String id;
  final String kind;
  final String lineLabel;
  final int amountMinor;
  final String occurredOn;
  final DateTime createdAt;
  final String? note;
}

final accountDataRepositoryProvider = Provider<AccountDataRepository>((ref) {
  return AccountDataRepository(
    FirebaseAuth.instance,
    FirebaseFirestore.instance,
  );
});

class AccountDataRepository {
  AccountDataRepository(this.auth, this.firestore);

  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  Future<List<AccountTransaction>?> fetchTransactions() async {
    final uid = auth.currentUser?.uid;
    if (uid == null) return null;

    final subcollection = await firestore
        .collection('users/$uid/transactions')
        .get()
        .timeout(const Duration(seconds: 15));

    final subcollectionTransactions = <AccountTransaction>[];
    for (final snapshot in subcollection.docs) {
      final transaction = _parseSubcollection(snapshot.id, snapshot.data());
      if (transaction != null) {
        subcollectionTransactions.add(transaction);
      }
    }

    if (subcollectionTransactions.isNotEmpty) {
      subcollectionTransactions.sort(
        (a, b) => b.createdAt.compareTo(a.createdAt),
      );
      return subcollectionTransactions;
    }

    final legacy = await firestore
        .doc('user_ledger_data/$uid')
        .get()
        .timeout(const Duration(seconds: 15));
    if (!legacy.exists) return null;

    final data = legacy.data();
    final payload = data?['payload'];
    if (payload is! Map) return null;

    final rows = payload['transactions'];
    if (rows is! List) return null;

    final transactions = <AccountTransaction>[];
    for (final row in rows) {
      if (row is! Map) continue;
      final transaction = _parsePayload(row);
      if (transaction != null) transactions.add(transaction);
    }

    transactions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return transactions;
  }

  AccountTransaction? _parseSubcollection(
    String fallbackId,
    Map<String, dynamic> data,
  ) {
    final id = data['id'] is String ? data['id'] as String : fallbackId;
    final kind = data['kind'];
    final lineId = data['lineId'];
    final amountMinor = data['amountMinor'];
    final dateIso = data['dateIso'];
    final createdAt = data['createdAt'];

    if (kind is! String ||
        (kind != 'income' && kind != 'expenditure') ||
        lineId is! String ||
        amountMinor is! num ||
        amountMinor < 0 ||
        dateIso is! String ||
        createdAt is! String) {
      return null;
    }

    final parsedCreatedAt = DateTime.tryParse(createdAt);
    if (parsedCreatedAt == null) return null;

    final note = data['note'] is String ? data['note'] as String : null;
    return AccountTransaction(
      id: id,
      kind: kind,
      lineLabel: lineId,
      amountMinor: amountMinor.round(),
      occurredOn: dateIso,
      createdAt: parsedCreatedAt,
      note: note,
    );
  }

  AccountTransaction? _parsePayload(Map row) {
    final id = row['id'];
    final kind = row['kind'];
    final lineId = row['lineId'];
    final amountMinor = row['amountMinor'];
    final dateIso = row['dateIso'];
    final createdAt = row['createdAt'];

    if (id is! String ||
        kind is! String ||
        (kind != 'income' && kind != 'expenditure') ||
        lineId is! String ||
        amountMinor is! num ||
        amountMinor < 0 ||
        dateIso is! String ||
        createdAt is! String) {
      return null;
    }

    final parsedCreatedAt = DateTime.tryParse(createdAt);
    if (parsedCreatedAt == null) return null;

    final note = row['note'] is String ? row['note'] as String : null;
    return AccountTransaction(
      id: id,
      kind: kind,
      lineLabel: lineId,
      amountMinor: amountMinor.round(),
      occurredOn: dateIso,
      createdAt: parsedCreatedAt,
      note: note,
    );
  }
}
