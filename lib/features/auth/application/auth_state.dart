class AuthState {
  const AuthState({
    this.isInitialized = false,
    this.isAuthenticated = false,
    this.isProfileComplete = false,
    this.isApproved = false,
    this.isSubscribed = false,
    this.isEstablishedAccount = false,
    this.email,
    this.society = '',
    this.circuit = '',
    this.diocese = '',
    this.errorMessage,
  });

  final bool isInitialized;
  final bool isAuthenticated;
  final bool isProfileComplete;
  final bool isApproved;
  final bool isSubscribed;
  final bool isEstablishedAccount;
  final String? email;
  final String society;
  final String circuit;
  final String diocese;
  final String? errorMessage;

  bool get canAccessDashboard =>
      isAuthenticated &&
      isProfileComplete &&
      isApproved &&
      (isSubscribed || isEstablishedAccount);

  AuthState copyWith({
    bool? isInitialized,
    bool? isAuthenticated,
    bool? isProfileComplete,
    bool? isApproved,
    bool? isSubscribed,
    bool? isEstablishedAccount,
    String? email,
    String? society,
    String? circuit,
    String? diocese,
    String? errorMessage,
    bool clearError = false,
  }) {
    return AuthState(
      isInitialized: isInitialized ?? this.isInitialized,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      isProfileComplete: isProfileComplete ?? this.isProfileComplete,
      isApproved: isApproved ?? this.isApproved,
      isSubscribed: isSubscribed ?? this.isSubscribed,
      isEstablishedAccount: isEstablishedAccount ?? this.isEstablishedAccount,
      email: email ?? this.email,
      society: society ?? this.society,
      circuit: circuit ?? this.circuit,
      diocese: diocese ?? this.diocese,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}
