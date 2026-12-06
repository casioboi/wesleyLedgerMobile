import 'package:flutter/material.dart';

import 'package:wesley_ledger_mobile/core/theme/app_theme.dart';
import 'package:wesley_ledger_mobile/core/widgets/app_components.dart';

void main() => runApp(const ComponentGalleryApp());

class ComponentGalleryApp extends StatelessWidget {
  const ComponentGalleryApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Wesley Ledger Component Review',
    theme: AppTheme.light,
    darkTheme: AppTheme.dark,
    home: const ComponentGalleryScreen(),
  );
}

class ComponentGalleryScreen extends StatefulWidget {
  const ComponentGalleryScreen({super.key});

  @override
  State<ComponentGalleryScreen> createState() => _ComponentGalleryScreenState();
}

class _ComponentGalleryScreenState extends State<ComponentGalleryScreen> {
  bool _isDark = false;
  bool _largeText = false;

  @override
  Widget build(BuildContext context) {
    final theme = _isDark ? AppTheme.dark : AppTheme.light;
    return Scaffold(
      appBar: AppBar(title: const Text('Component review')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final previews = [
            _DevicePreview(
              title: 'Compact phone · 375 dp',
              width: 375,
              theme: theme,
              largeText: _largeText,
            ),
            _DevicePreview(
              title: 'Large screen · 600 dp content',
              width: 600,
              theme: theme,
              largeText: _largeText,
            ),
          ];

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text('Shared components', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(
                'Presentation preview only · sample content is not live ledger data.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 16,
                runSpacing: 12,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, label: Text('Light')),
                      ButtonSegment(value: true, label: Text('Dark')),
                    ],
                    selected: {_isDark},
                    onSelectionChanged: (selection) =>
                        setState(() => _isDark = selection.single),
                  ),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, label: Text('Normal text')),
                      ButtonSegment(value: true, label: Text('Large text')),
                    ],
                    selected: {_largeText},
                    onSelectionChanged: (selection) =>
                        setState(() => _largeText = selection.single),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              if (constraints.maxWidth >= 1120)
                Wrap(spacing: 24, runSpacing: 24, children: previews)
              else
                ...previews,
            ],
          );
        },
      ),
    );
  }
}

class _DevicePreview extends StatelessWidget {
  const _DevicePreview({
    required this.title,
    required this.width,
    required this.theme,
    required this.largeText,
  });

  final String title;
  final double width;
  final ThemeData theme;
  final bool largeText;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 24),
    child: SizedBox(
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.scaffoldBackgroundColor,
          border: Border.all(color: theme.colorScheme.outline),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Theme(
          data: theme,
          child: MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(textScaler: TextScaler.linear(largeText ? 1.7 : 1)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 16),
                  const AppPrimaryButton(
                    label: 'Save changes',
                    icon: Icons.check_rounded,
                    onPressed: _noop,
                  ),
                  const SizedBox(height: 16),
                  const AppSummaryCard(
                    label: 'Quarter summary · Example',
                    value: 'GHS 120.00',
                    detail: 'Illustrative component preview',
                    icon: Icons.account_balance_wallet_outlined,
                  ),
                  const SizedBox(height: 16),
                  const AppFormField(
                    label: 'Society name',
                    hintText: 'Enter a name',
                    helperText: 'Visible label and helper text',
                  ),
                  const SizedBox(height: 16),
                  const AppTransactionRow(
                    title: 'Example transaction',
                    subtitle: 'Income · Today',
                    amount: '+ GHS 120.00',
                    leadingIcon: Icons.south_west_rounded,
                    isPositive: true,
                  ),
                  const SizedBox(height: 16),
                  const AppChartFrame(
                    title: 'Chart container',
                    summary: 'Illustrative chart placeholder.',
                    child: SizedBox(
                      height: 72,
                      child: Center(child: Icon(Icons.show_chart_rounded)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const AppNotificationItem(
                    title: 'Example notification',
                    message: 'Notification detail appears here.',
                    timestampLabel: 'Recently',
                    isRead: false,
                  ),
                  const SizedBox(height: 16),
                  const AppSuccessMessage(message: 'Saved successfully'),
                  const SizedBox(height: 16),
                  const AppErrorState(
                    title: 'Could not load',
                    message: 'Retry when your connection is available.',
                    actionLabel: 'Retry',
                    onAction: _noop,
                  ),
                  const SizedBox(height: 16),
                  const AppEmptyState(
                    icon: Icons.inbox_outlined,
                    title: 'No entries yet',
                    message: 'Entries will appear here when available.',
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

void _noop() {}
