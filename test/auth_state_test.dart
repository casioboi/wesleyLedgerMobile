import 'package:flutter_test/flutter_test.dart';
import 'package:wesley_ledger_mobile/features/auth/application/auth_state.dart';

void main() {
  group('AuthState', () {
    test('unauthenticated users cannot access the dashboard', () {
      const state = AuthState();
      expect(state.canAccessDashboard, isFalse);
    });

    test(
      'complete, approved and subscribed users can access the dashboard',
      () {
        final state = const AuthState(
          isInitialized: true,
          isAuthenticated: true,
          isProfileComplete: true,
          isApproved: true,
          isSubscribed: true,
        );

        expect(state.canAccessDashboard, isTrue);
      },
    );

    test(
      'established legacy accounts bypass approval and subscription gaps',
      () {
        const state = AuthState(
          isInitialized: true,
          isAuthenticated: true,
          isProfileComplete: true,
          isApproved: true,
          isSubscribed: false,
          isEstablishedAccount: true,
        );

        expect(state.canAccessDashboard, isTrue);
      },
    );

    test('pending approval blocks dashboard access', () {
      final state = const AuthState(
        isInitialized: true,
        isAuthenticated: true,
        isProfileComplete: true,
        isApproved: false,
        isSubscribed: true,
      );

      expect(state.canAccessDashboard, isFalse);
    });
  });
}
