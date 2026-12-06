import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/application/auth_controller.dart';
import '../../features/auth/presentation/auth_screen.dart';
import '../../features/auth/presentation/approval_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/route_loading_screen.dart';
import '../../features/auth/presentation/subscription_required_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/ledger/presentation/ledger_screen.dart';
import '../../features/more/presentation/more_screen.dart';
import '../../features/profile/presentation/profile_setup_screen.dart';
import '../../features/reports/presentation/reports_screen.dart';
import '../../features/shell/presentation/app_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final authState = ref.read(authControllerProvider);
      final location = state.matchedLocation;

      if (!authState.isInitialized) {
        return location == '/splash' ? null : '/splash';
      }

      if (!authState.isAuthenticated) {
        if (location == '/welcome' || location == '/auth') {
          return null;
        }
        return '/welcome';
      }

      if (!authState.isProfileComplete) {
        if (location == '/profile-setup') {
          return null;
        }
        return '/profile-setup';
      }

      if (!authState.isApproved) {
        if (location == '/pending-approval') {
          return null;
        }
        return '/pending-approval';
      }

      if (!authState.isSubscribed) {
        if (location == '/subscription-required') {
          return null;
        }
        return '/subscription-required';
      }

      if (location == '/welcome' ||
          location == '/auth' ||
          location == '/splash' ||
          location == '/profile-setup' ||
          location == '/pending-approval' ||
          location == '/subscription-required') {
        return '/home';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/loading',
        builder: (context, state) => RouteLoadingScreen(
          destination: state.uri.queryParameters['next'] ?? '/home',
        ),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(path: '/auth', builder: (context, state) => const AuthScreen()),
      GoRoute(
        path: '/profile-setup',
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: '/pending-approval',
        builder: (context, state) => const PendingApprovalScreen(),
      ),
      GoRoute(
        path: '/subscription-required',
        builder: (context, state) => const SubscriptionRequiredScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/home',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/ledger',
                name: 'ledger',
                builder: (context, state) => const LedgerScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/reports',
                name: 'reports',
                builder: (context, state) => const ReportsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/more',
                name: 'more',
                builder: (context, state) => const MoreScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
  );

  ref.listen(authControllerProvider, (_, _) => router.refresh());
  ref.onDispose(router.dispose);

  return router;
});
