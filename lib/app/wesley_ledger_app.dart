import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/app_theme.dart';
import '../core/theme/theme_preference_controller.dart';
import 'router/app_router.dart';

class WesleyLedgerApp extends ConsumerWidget {
  const WesleyLedgerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: 'Wesley Ledger',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ref.watch(themePreferenceControllerProvider),
      routerConfig: ref.watch(appRouterProvider),
    );
  }
}
