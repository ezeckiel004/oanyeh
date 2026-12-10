import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router/app_router.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/notifications/push_notification_providers.dart';
import '../../data/auth_data_providers.dart';
import '../../domain/entities/auth_onboarding_selection.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/registration_pending.dart';
import '../../domain/repositories/auth_repository.dart';

enum AuthFlowStatus {
  initial,
  loading,
  unauthenticated,
  pendingEmailVerification,
  authenticated,
}

/// Presentation state for authentication and initial onboarding selection.
class AuthState {
  const AuthState({
    this.status = AuthFlowStatus.initial,
    this.session,
    this.pendingRegistration,
    this.onboardingSelection = const AuthOnboardingSelection(),
    this.failure,
    this.isResendingOtp = false,
    this.otpResentSuccess = false,
  });

  final AuthFlowStatus status;
  final AuthSession? session;
  final RegistrationPending? pendingRegistration;
  final AuthOnboardingSelection onboardingSelection;
  final AppFailure? failure;
  final bool isResendingOtp;
  final bool otpResentSuccess;

  bool get isLoading => status == AuthFlowStatus.loading;

  bool get isAuthenticated =>
      status == AuthFlowStatus.authenticated && session != null;

  AuthState copyWith({
    AuthFlowStatus? status,
    AuthSession? session,
    bool clearSession = false,
    RegistrationPending? pendingRegistration,
    bool clearPendingRegistration = false,
    AuthOnboardingSelection? onboardingSelection,
    AppFailure? failure,
    bool clearFailure = false,
    bool? isResendingOtp,
    bool? otpResentSuccess,
  }) {
    return AuthState(
      status: status ?? this.status,
      session: clearSession ? null : (session ?? this.session),
      pendingRegistration: clearPendingRegistration
          ? null
          : (pendingRegistration ?? this.pendingRegistration),
      onboardingSelection: onboardingSelection ?? this.onboardingSelection,
      failure: clearFailure ? null : (failure ?? this.failure),
      isResendingOtp: isResendingOtp ?? this.isResendingOtp,
      otpResentSuccess: otpResentSuccess ?? this.otpResentSuccess,
    );
  }
}

/// Manages authentication lifecycle and initial mode/faith selection (F1).
class AuthNotifier extends Notifier<AuthState> {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  @override
  AuthState build() => const AuthState();

  void selectRelationshipChoice(InitialRelationshipChoice choice) {
    state = state.copyWith(
      onboardingSelection: state.onboardingSelection.copyWith(
        relationshipChoice: choice,
      ),
    );
  }

  void toggleFaithQuestions() {
    state = state.copyWith(
      onboardingSelection: state.onboardingSelection.copyWith(
        faithQuestionsEnabled: !state.onboardingSelection.faithQuestionsEnabled,
      ),
    );
  }

  void setFaithQuestionsEnabled(bool enabled) {
    state = state.copyWith(
      onboardingSelection: state.onboardingSelection.copyWith(
        faithQuestionsEnabled: enabled,
      ),
    );
  }

  void clearFeedback() {
    state = state.copyWith(
      clearFailure: true,
      otpResentSuccess: false,
    );
  }

  Future<void> restoreSession() async {
    state = state.copyWith(
      status: AuthFlowStatus.loading,
      clearFailure: true,
    );
    try {
      final restored = await _repository.restoreSession();
      if (restored != null) {
        state = state.copyWith(
          status: AuthFlowStatus.authenticated,
          session: restored,
          clearPendingRegistration: true,
          clearFailure: true,
        );
        ref.read(authSessionProvider.notifier).setAuthenticated(true);
      } else {
        state = state.copyWith(
          status: AuthFlowStatus.unauthenticated,
          clearSession: true,
        );
        ref.read(authSessionProvider.notifier).setAuthenticated(false);
      }
    } on AppFailure catch (failure) {
      state = state.copyWith(
        status: AuthFlowStatus.unauthenticated,
        clearSession: true,
        failure: failure,
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(false);
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    required DateTime birthDate,
    String? phoneE164,
    required String acceptedTermsVersion,
    required String acceptedPrivacyVersion,
  }) async {
    state = state.copyWith(
      status: AuthFlowStatus.loading,
      clearFailure: true,
      otpResentSuccess: false,
    );
    try {
      final pending = await _repository.register(
        email: email,
        password: password,
        birthDate: birthDate,
        phoneE164: phoneE164,
        acceptedTermsVersion: acceptedTermsVersion,
        acceptedPrivacyVersion: acceptedPrivacyVersion,
      );
      state = state.copyWith(
        status: AuthFlowStatus.pendingEmailVerification,
        pendingRegistration: pending,
        clearSession: true,
        clearFailure: true,
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(false);
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        status: AuthFlowStatus.unauthenticated,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> verifyEmailOtp({
    required String email,
    required String code,
  }) async {
    state = state.copyWith(
      status: AuthFlowStatus.loading,
      clearFailure: true,
      otpResentSuccess: false,
    );
    try {
      final session = await _repository.verifyEmailOtp(
        email: email,
        code: code,
      );
      state = state.copyWith(
        status: AuthFlowStatus.authenticated,
        session: session,
        clearPendingRegistration: true,
        clearFailure: true,
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(true);
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        status: AuthFlowStatus.pendingEmailVerification,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> resendEmailVerification({required String email}) async {
    state = state.copyWith(
      isResendingOtp: true,
      otpResentSuccess: false,
      clearFailure: true,
    );
    try {
      await _repository.resendEmailVerification(email: email);
      state = state.copyWith(
        isResendingOtp: false,
        otpResentSuccess: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isResendingOtp: false,
        otpResentSuccess: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(
      status: AuthFlowStatus.loading,
      clearFailure: true,
      otpResentSuccess: false,
    );
    try {
      final session = await _repository.login(
        email: email,
        password: password,
      );
      state = state.copyWith(
        status: AuthFlowStatus.authenticated,
        session: session,
        clearPendingRegistration: true,
        clearFailure: true,
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(true);
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        status: AuthFlowStatus.unauthenticated,
        failure: failure,
      );
      return false;
    }
  }

  Future<void> logout() async {
    state = state.copyWith(status: AuthFlowStatus.loading, clearFailure: true);
    try {
      await ref.read(pushNotificationServiceProvider).unregisterCurrentDevice();
    } catch (_) {
      // Best-effort push token cleanup must never block logout.
    }
    try {
      await _repository.logout();
    } finally {
      state = state.copyWith(
        status: AuthFlowStatus.unauthenticated,
        clearSession: true,
        clearPendingRegistration: true,
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(false);
    }
  }

  Future<void> logoutAll() async {
    state = state.copyWith(status: AuthFlowStatus.loading, clearFailure: true);
    try {
      await ref.read(pushNotificationServiceProvider).unregisterCurrentDevice();
    } catch (_) {
      // Best-effort push token cleanup must never block logoutAll.
    }
    try {
      await _repository.logoutAll();
    } finally {
      state = state.copyWith(
        status: AuthFlowStatus.unauthenticated,
        clearSession: true,
        clearPendingRegistration: true,
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(false);
    }
  }
}

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
