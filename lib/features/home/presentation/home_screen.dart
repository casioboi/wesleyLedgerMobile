import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../data/account_data_repository.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final repository = ref.watch(accountDataRepositoryProvider);

    return FutureBuilder<List<AccountTransaction>?>(
      future: repository.fetchTransactions(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.cloud_off_outlined, size: 48),
                    const SizedBox(height: 12),
                    const Text('Could not load account records.'),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: () => setState(() {}),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final documents = snapshot.data ?? const <AccountTransaction>[];
        final metrics = [
          _MetricCard(
            label: 'Income',
            amount: _formatMinor(_sumByKind(documents, 'income')),
            color: AppColors.success,
          ),
          _MetricCard(
            label: 'Expenditure',
            amount: _formatMinor(_sumByKind(documents, 'expenditure')),
            color: AppColors.warning,
          ),
          _MetricCard(
            label: 'Net',
            amount: _formatMinor(
              _sumByKind(documents, 'income') -
                  _sumByKind(documents, 'expenditure'),
            ),
            color: AppColors.navy,
          ),
        ];

        final recentTransactions = documents.map((transaction) {
          final isIncome = transaction.kind == 'income';
          return _RecentTransaction(
            label: transaction.lineLabel,
            type: isIncome ? 'Income' : 'Expenditure',
            amount:
                '${isIncome ? '+' : '-'}${_formatMinor(transaction.amountMinor)}',
            date: _formatDate(transaction.occurredOn),
          );
        }).toList();

        return Scaffold(
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: [
                Text(
                  'Stewardship, at a glance.',
                  style: theme.textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Quarter overview and recent activity',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: metrics.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.45,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemBuilder: (context, index) => metrics[index],
                ),
                const SizedBox(height: 24),
                Text('Recent transactions', style: theme.textTheme.titleMedium),
                const SizedBox(height: 12),
                if (recentTransactions.isEmpty)
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'No ledger entries yet. Add your first transaction.',
                      ),
                    ),
                  )
                else
                  ...recentTransactions,
              ],
            ),
          ),
        );
      },
    );
  }

  int _sumByKind(List<AccountTransaction> transactions, String kind) {
    return transactions
        .where((transaction) => transaction.kind == kind)
        .fold<int>(0, (total, transaction) => total + transaction.amountMinor);
  }

  String _formatMinor(int amountMinor) {
    final absoluteAmount = amountMinor.abs();
    final cedi = absoluteAmount ~/ 100;
    final pesewas = absoluteAmount % 100;
    final sign = amountMinor < 0 ? '-' : '';
    return '$sign GHS $cedi.${pesewas.toString().padLeft(2, '0')}';
  }

  String _formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      final today = DateTime.now();
      if (date.year == today.year &&
          date.month == today.month &&
          date.day == today.day) {
        return 'Today';
      }
      return '${date.day}/${date.month}';
    } catch (_) {
      return isoDate;
    }
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.amount,
    required this.color,
  });

  final String label;
  final String amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: theme.textTheme.labelLarge),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.trending_up_rounded,
                    color: color,
                    size: 16,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(amount, style: theme.textTheme.titleLarge),
          ],
        ),
      ),
    );
  }
}

class _RecentTransaction extends StatelessWidget {
  const _RecentTransaction({
    required this.label,
    required this.type,
    required this.amount,
    required this.date,
  });

  final String label;
  final String type;
  final String amount;
  final String date;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isIncome = type == 'Income';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isIncome
              ? AppColors.success.withValues(alpha: 0.12)
              : AppColors.warning.withValues(alpha: 0.12),
          child: Icon(
            isIncome
                ? Icons.arrow_downward_rounded
                : Icons.arrow_upward_rounded,
            color: isIncome ? AppColors.success : AppColors.warning,
          ),
        ),
        title: Text(label, style: theme.textTheme.titleMedium),
        subtitle: Text('$type • $date', style: theme.textTheme.bodySmall),
        trailing: Text(
          amount,
          style: theme.textTheme.titleMedium?.copyWith(
            color: isIncome ? AppColors.success : AppColors.warning,
          ),
        ),
      ),
    );
  }
}
