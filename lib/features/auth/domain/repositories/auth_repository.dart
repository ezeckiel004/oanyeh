import '../entities/auth_session.dart';
import '../entities/auth_user.dart';
import '../entities/registration_pending.dart';

/// Contract for authentication operations (email OTP verification per D4).
abstract interface class AuthRepository {
  Future<RegistrationPending> register({
    required String email,
    required String password,
    required DateTime birthDate,
    String? phoneE164,
    required String acceptedTermsVersion,
    required String acceptedPrivacyVersion,
  });

  Future<AuthSession> verifyEmailOtp({
    required String email,
    required String code,
  });

  Future<void> resendEmailVerification({required String email});

  Future<AuthSession> login({
    required String email,
    required String password,
  });

  Future<AuthSession?> restoreSession();

  Future<AuthUser> getMe();

  Future<void> logout();

  Future<void> logoutAll();
}
