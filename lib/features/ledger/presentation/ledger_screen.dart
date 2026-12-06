import 'package:flutter/material.dart';

import '../../shell/presentation/foundation_page.dart';

class LedgerScreen extends StatelessWidget {
  const LedgerScreen({super.key});

  @override
  Widget build(BuildContext context) => const FoundationPage(
    icon: Icons.menu_book_outlined,
    title: 'Ledger',
    message: 'Income, expenditure and remittance records will appear here.',
  );
}
