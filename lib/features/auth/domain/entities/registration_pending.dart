import 'auth_user.dart';

/// Pending account awaiting mandatory email OTP verification (D4).
class RegistrationPending {
  const RegistrationPending({
    required this.userId,
    required this.email,
    required this.status,
    required this.verificationExpiresAt,
  });

  final String userId;
  final String email;
  final AuthAccountStatus status;
  final DateTime verificationExpiresAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is RegistrationPending &&
            other.userId == userId &&
            other.email == email &&
            other.status == status &&
            other.verificationExpiresAt == verificationExpiresAt;
  }

  @override
  int get hashCode =>
      Object.hash(userId, email, status, verificationExpiresAt);
}
