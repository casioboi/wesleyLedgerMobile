import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'auth_state.dart';

final authControllerProvider = NotifierProvider<AuthController, AuthState>(
  AuthController.new,
);

class AuthController extends Notifier<AuthState> {
  @override
  AuthState build() {
    _restoreSession();
    return const AuthState();
  }

  Future<void> _restoreSession() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        state = const AuthState(isInitialized: true);
        return;
      }
      await _loadAccount(user);
    } on FirebaseException {
      state = const AuthState(isInitialized: true);
    } catch (_) {
      state = const AuthState(isInitialized: true);
    }
  }

  void initialize() {
    if (!state.isInitialized) {
      state = state.copyWith(isInitialized: true);
    }
  }

  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email.trim(), password: password)
          .timeout(const Duration(seconds: 20));
      await _loadAccount(credential.user).timeout(const Duration(seconds: 20));
      return null;
    } on FirebaseAuthException catch (error) {
      final message = switch (error.code) {
        'invalid-email' => 'Enter a valid email address.',
        'user-disabled' => 'This account has been disabled.',
        'user-not-found' => 'No account was found for this email.',
        'wrong-password' => 'The email or password is incorrect.',
        'invalid-credential' => 'The email or password is incorrect.',
        'too-many-requests' => 'Too many attempts. Try again later.',
        'network-request-failed' =>
          'Check your internet connection and try again.',
        _ => 'Sign-in failed. Please try again.',
      };
      state = state.copyWith(isInitialized: true, errorMessage: message);
      return message;
    } on TimeoutException {
      const message =
          'Firebase did not respond in time. Check the connection and try again.';
      state = state.copyWith(isInitialized: true, errorMessage: message);
      return message;
    } catch (_) {
      const message = 'Sign-in failed. Please try again.';
      state = state.copyWith(isInitialized: true, errorMessage: message);
      return message;
    }
  }

  Future<void> _loadAccount(User? user) async {
    if (user == null) {
      state = const AuthState(isInitialized: true);
      return;
    }

    try {
      final firestore = FirebaseFirestore.instance;
      final metadata = (await firestore.doc('users_metadata/${user.uid}').get())
          .data();
      final profile =
          (await firestore.doc('users/${user.uid}/profile/default').get())
              .data();
      final subscription =
          (await firestore.doc('subscriptions/${user.uid}').get()).data();

      final legacyLedger = await firestore
          .doc('user_ledger_data/${user.uid}')
          .get();
      final transactionSample = await firestore
          .collection('users/${user.uid}/transactions')
          .limit(1)
          .get();

      final society = (profile?['society'] as String?)?.trim() ?? '';
      final circuit = (profile?['circuit'] as String?)?.trim() ?? '';
      final diocese = (profile?['diocese'] as String?)?.trim() ?? '';
      final isProfileComplete =
          society.isNotEmpty && circuit.isNotEmpty && diocese.isNotEmpty;
      final approvalFieldMissing =
          metadata == null || !metadata.containsKey('approved');
      final hasLegacyRecord =
          legacyLedger.exists || transactionSample.docs.isNotEmpty;
      final isEstablishedAccount = approvalFieldMissing || hasLegacyRecord;
      final isApproved = metadata?['approved'] == true || isEstablishedAccount;
      final isSubscribed =
          isEstablishedAccount || subscription?['status'] == 'active';

      state = AuthState(
        isInitialized: true,
        isAuthenticated: true,
        isProfileComplete: isProfileComplete,
        isApproved: isApproved,
        isSubscribed: isSubscribed,
        isEstablishedAccount: isEstablishedAccount,
        email: user.email,
        society: society,
        circuit: circuit,
        diocese: diocese,
      );
    } on TimeoutException {
      state = AuthState(
        isInitialized: true,
        isAuthenticated: true,
        errorMessage: 'Account verification timed out. Try again.',
      );
    } on FirebaseException catch (_) {
      state = AuthState(
        isInitialized: true,
        isAuthenticated: true,
        errorMessage: 'Could not verify account access. Try again.',
      );
    }
  }

  Future<String?> completeProfile({
    required String society,
    required String circuit,
    required String diocese,
    required String newPassword,
  }) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return 'Sign in again to complete setup.';
    }

    try {
      await user.updatePassword(newPassword);
      await FirebaseFirestore.instance
          .doc('users/${user.uid}/profile/default')
          .set(<String, dynamic>{
            'society': society.trim(),
            'circuit': circuit.trim(),
            'diocese': diocese.trim(),
            'updatedAt': DateTime.now().toUtc().toIso8601String(),
          }, SetOptions(merge: true));

      state = state.copyWith(
        isProfileComplete: true,
        society: society.trim(),
        circuit: circuit.trim(),
        diocese: diocese.trim(),
        clearError: true,
      );
      return null;
    } on FirebaseAuthException catch (error) {
      final message = switch (error.code) {
        'weak-password' => 'Use a stronger new password.',
        'requires-recent-login' => 'Sign in again, then complete setup.',
        _ => 'Could not update the password or profile.',
      };
      state = state.copyWith(errorMessage: message);
      return message;
    } on FirebaseException catch (_) {
      const message = 'Could not save the profile. Try again.';
      state = state.copyWith(errorMessage: message);
      return message;
    }
  }

  Future<void> sendPasswordReset(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException {
      state = state.copyWith(
        errorMessage: 'Could not send a password reset email.',
      );
    }
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
    state = const AuthState(isInitialized: true);
  }
}
