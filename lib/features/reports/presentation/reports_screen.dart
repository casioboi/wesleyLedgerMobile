import 'package:flutter/material.dart';

import '../../shell/presentation/foundation_page.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) => const FoundationPage(
    icon: Icons.insert_chart_outlined_rounded,
    title: 'Reports',
    message: 'Quarterly reports and GRI summaries will appear here.',
  );
}
