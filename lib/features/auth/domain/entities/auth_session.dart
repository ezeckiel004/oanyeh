import 'auth_user.dart';

/// Authenticated session containing JWT tokens and account state.
class AuthSession {
  const AuthSession({
    required this.accessToken,
    required this.refreshToken,
    required this.expiresInSeconds,
    required this.user,
  });

  final String accessToken;
  final String refreshToken;
  final int expiresInSeconds;
  final AuthUser user;

  AuthSession copyWith({
    String? accessToken,
    String? refreshToken,
    int? expiresInSeconds,
    AuthUser? user,
  }) {
    return AuthSession(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
      expiresInSeconds: expiresInSeconds ?? this.expiresInSeconds,
      user: user ?? this.user,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AuthSession &&
            other.accessToken == accessToken &&
            other.refreshToken == refreshToken &&
            other.expiresInSeconds == expiresInSeconds &&
            other.user == user;
  }

  @override
  int get hashCode =>
      Object.hash(accessToken, refreshToken, expiresInSeconds, user);
}
