import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wesley_ledger_mobile/core/widgets/app_components.dart';

void main() {
  Widget host(Widget child) => MaterialApp(
    theme: ThemeData(useMaterial3: true),
    home: Scaffold(body: Center(child: child)),
  );

  testWidgets('primary action exposes label and loading progress accessibly', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const AppPrimaryButton(
          label: 'Save changes',
          onPressed: null,
          isLoading: true,
        ),
      ),
    );

    expect(find.text('Save changes'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
  });

  testWidgets('summary card renders its title, value and supporting detail', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const AppSummaryCard(
          label: 'Income',
          value: 'GHS 125.00',
          detail: 'This quarter',
        ),
      ),
    );

    expect(find.text('Income'), findsOneWidget);
    expect(find.text('GHS 125.00'), findsOneWidget);
    expect(find.text('This quarter'), findsOneWidget);
  });

  testWidgets('empty state provides a clear message and optional action', (
    tester,
  ) async {
    var actionCalled = false;
    await tester.pumpWidget(
      host(
        AppEmptyState(
          icon: Icons.inbox_outlined,
          title: 'Nothing here yet',
          message: 'New items will appear here.',
          actionLabel: 'Refresh',
          onAction: () => actionCalled = true,
        ),
      ),
    );

    await tester.tap(find.text('Refresh'));
    expect(actionCalled, isTrue);
    expect(find.text('Nothing here yet'), findsOneWidget);
  });

  testWidgets('icon action exposes its accessible label and invokes callback', (
    tester,
  ) async {
    var actionCalled = false;
    await tester.pumpWidget(
      host(
        AppIconButton(
          icon: Icons.notifications_outlined,
          label: 'Notifications',
          onPressed: () => actionCalled = true,
        ),
      ),
    );

    expect(find.byTooltip('Notifications'), findsOneWidget);
    await tester.tap(find.byTooltip('Notifications'));
    expect(actionCalled, isTrue);
  });

  testWidgets('form field keeps a visible label and forwards input', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      host(
        AppFormField(
          label: 'Society name',
          controller: controller,
          hintText: 'Enter society',
        ),
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'Accra Central');
    expect(find.text('Society name'), findsOneWidget);
    expect(controller.text, 'Accra Central');
  });

  testWidgets('transaction row shows supplied labels and amount verbatim', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const AppTransactionRow(
          title: 'Sunday offering',
          subtitle: 'Income · 5 Dec',
          amount: '+ GHS 80.00',
          leadingIcon: Icons.south_west_rounded,
          isPositive: true,
        ),
      ),
    );

    expect(find.text('Sunday offering'), findsOneWidget);
    expect(find.text('Income · 5 Dec'), findsOneWidget);
    expect(find.text('+ GHS 80.00'), findsOneWidget);
  });

  testWidgets(
    'transaction title stays readable at large text on compact width',
    (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(375, 800);
      tester.platformDispatcher.textScaleFactorTestValue = 1.7;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await tester.pumpWidget(
        MaterialApp(
          theme: ThemeData(useMaterial3: true),
          home: const Scaffold(
            body: Padding(
              padding: EdgeInsets.all(20),
              child: AppTransactionRow(
                title: 'Example transaction',
                subtitle: 'Income · Today',
                amount: '+ GHS 120.00',
                leadingIcon: Icons.south_west_rounded,
                isPositive: true,
              ),
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      final titleWidth = tester.getSize(find.text('Example transaction')).width;
      expect(titleWidth, greaterThanOrEqualTo(160));
    },
  );

  testWidgets('chart frame gives its summary a semantic label', (tester) async {
    await tester.pumpWidget(
      host(
        const AppChartFrame(
          title: 'Income by month',
          summary: 'Income increased from October to December.',
          child: SizedBox(height: 80, child: ColoredBox(color: Colors.blue)),
        ),
      ),
    );

    expect(find.text('Income by month'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Semantics &&
            widget.properties.label ==
                'Income increased from October to December.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('notification item shows unread state and action', (
    tester,
  ) async {
    var actionCalled = false;
    await tester.pumpWidget(
      host(
        AppNotificationItem(
          title: 'Sync needs attention',
          message: 'Review the pending update.',
          timestampLabel: 'Just now',
          isRead: false,
          onTap: () => actionCalled = true,
        ),
      ),
    );

    expect(find.text('Sync needs attention'), findsOneWidget);
    expect(find.textContaining('Just now'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('notification-unread-indicator')),
      findsOneWidget,
    );
    await tester.tap(find.text('Sync needs attention'));
    expect(actionCalled, isTrue);
  });

  testWidgets('feedback components communicate loading, error, and success', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppLoadingState(message: 'Loading records'),
            AppErrorState(
              title: 'Could not load records',
              message: 'Check your connection and try again.',
            ),
            AppSuccessMessage(message: 'Changes saved'),
          ],
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Could not load records'), findsOneWidget);
    expect(find.text('Changes saved'), findsOneWidget);
  });

  testWidgets('confirmation dialog returns false when cancelled', (
    tester,
  ) async {
    var confirmed = true;
    await tester.pumpWidget(
      host(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              confirmed =
                  await showAppConfirmationDialog(
                    context: context,
                    title: 'Archive entry?',
                    message: 'You can restore it later.',
                  ) ??
                  false;
            },
            child: const Text('Open dialog'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open dialog'));
    await tester.pumpAndSettle();
    expect(find.text('Archive entry?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(confirmed, isFalse);
  });

  testWidgets('confirmation dialog returns true on explicit confirmation', (
    tester,
  ) async {
    var confirmed = false;
    await tester.pumpWidget(
      host(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              confirmed =
                  await showAppConfirmationDialog(
                    context: context,
                    title: 'Remove item?',
                    message: 'This action cannot be undone.',
                    confirmLabel: 'Remove',
                    isDestructive: true,
                  ) ??
                  false;
            },
            child: const Text('Open dialog'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open dialog'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(confirmed, isTrue);
  });

  testWidgets('bottom sheet presents supplied content with a drag handle', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        Builder(
          builder: (context) => TextButton(
            onPressed: () => showAppBottomSheet<void>(
              context: context,
              builder: (_) => const Text('Filter entries'),
            ),
            child: const Text('Open sheet'),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open sheet'));
    await tester.pumpAndSettle();
    expect(find.text('Filter entries'), findsOneWidget);
    expect(
      find.byKey(const ValueKey('app-bottom-sheet-handle')),
      findsOneWidget,
    );
  });
}
