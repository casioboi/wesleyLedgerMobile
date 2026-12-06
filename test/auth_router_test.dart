import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesley_ledger_mobile/app/wesley_ledger_app.dart';

void main() {
  testWidgets('splash completes initialization and opens the welcome screen', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: WesleyLedgerApp()));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump();

    expect(
      find.text('Stewardship, organized for your society.'),
      findsOneWidget,
    );

    await tester.pump(const Duration(seconds: 2));
    expect(
      find.text('Stewardship, organized for your society.'),
      findsOneWidget,
    );
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
