/// Role assigned to an authenticated OANYEH account.
enum AuthAccountRole { user, moderator, admin, unknown }

/// Lifecycle status of an OANYEH account.
enum AuthAccountStatus {
  pendingVerification,
  active,
  suspended,
  banned,
  deleted,
  unknown,
}

/// Authenticated user account summary.
class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.role,
    required this.status,
    required this.emailVerified,
    required this.phoneVerified,
    required this.hasCompletedProfile,
    required this.createdAt,
  });

  final String id;
  final String email;
  final AuthAccountRole role;
  final AuthAccountStatus status;
  final bool emailVerified;
  final bool phoneVerified;
  final bool hasCompletedProfile;
  final DateTime createdAt;

  AuthUser copyWith({
    String? id,
    String? email,
    AuthAccountRole? role,
    AuthAccountStatus? status,
    bool? emailVerified,
    bool? phoneVerified,
    bool? hasCompletedProfile,
    DateTime? createdAt,
  }) {
    return AuthUser(
      id: id ?? this.id,
      email: email ?? this.email,
      role: role ?? this.role,
      status: status ?? this.status,
      emailVerified: emailVerified ?? this.emailVerified,
      phoneVerified: phoneVerified ?? this.phoneVerified,
      hasCompletedProfile: hasCompletedProfile ?? this.hasCompletedProfile,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AuthUser &&
            other.id == id &&
            other.email == email &&
            other.role == role &&
            other.status == status &&
            other.emailVerified == emailVerified &&
            other.phoneVerified == phoneVerified &&
            other.hasCompletedProfile == hasCompletedProfile &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        email,
        role,
        status,
        emailVerified,
        phoneVerified,
        hasCompletedProfile,
        createdAt,
      );
}
