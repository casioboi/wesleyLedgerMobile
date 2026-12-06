import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.menu_book_outlined),
      selectedIcon: Icon(Icons.menu_book_rounded),
      label: 'Ledger',
    ),
    NavigationDestination(
      icon: Icon(Icons.insert_chart_outlined_rounded),
      selectedIcon: Icon(Icons.insert_chart_rounded),
      label: 'Reports',
    ),
    NavigationDestination(
      icon: Icon(Icons.more_horiz_rounded),
      selectedIcon: Icon(Icons.more_horiz_rounded),
      label: 'More',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final logo = Theme.of(context).brightness == Brightness.dark
        ? 'assets/branding/png/wesley_ledger_dark.png'
        : 'assets/branding/png/wesley_ledger_light.png';

    return Scaffold(
      appBar: AppBar(
        title: Image.asset(
          logo,
          width: 152,
          height: 34,
          fit: BoxFit.contain,
          semanticLabel: 'Wesley Ledger',
        ),
      ),
      body: SafeArea(top: false, child: navigationShell),
      bottomNavigationBar: NavigationBar(
        selectedIndex: navigationShell.currentIndex,
        destinations: _destinations,
        onDestinationSelected: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
      ),
    );
  }
}
