import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import 'auth_background.dart';

class RouteLoadingScreen extends StatefulWidget {
  const RouteLoadingScreen({required this.destination, super.key});

  final String destination;

  static const allowedDestinations = {
    '/home',
    '/ledger',
    '/reports',
    '/more',
    '/profile-setup',
    '/pending-approval',
    '/subscription-required',
  };

  @override
  State<RouteLoadingScreen> createState() => _RouteLoadingScreenState();
}

class _RouteLoadingScreenState extends State<RouteLoadingScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(_navigateAfterDelay());
  }

  Future<void> _navigateAfterDelay() async {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    await Future<void>.delayed(
      reduceMotion ? Duration.zero : const Duration(milliseconds: 350),
    );
    if (!mounted) return;

    final destination =
        RouteLoadingScreen.allowedDestinations.contains(widget.destination)
        ? widget.destination
        : '/home';
    context.go(destination);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AuthBackground(
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/branding/png/wesley_ledger_dark.png',
                  width: 210,
                  fit: BoxFit.contain,
                  semanticLabel: 'Wesley Ledger',
                ),
                const SizedBox(height: 28),
                const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: AppColors.mutedGold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Opening account',
                  style: Theme.of(context).textTheme.labelLarge
                      ?.copyWith(color: AppColors.steelBlue),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
