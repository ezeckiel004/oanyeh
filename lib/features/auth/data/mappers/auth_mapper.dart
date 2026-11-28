import 'package:oanyeh_api/oanyeh_api.dart';

import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/registration_pending.dart';

/// Maps OpenAPI auth DTOs (`oanyeh_api`) to pure domain entities.
abstract final class AuthMapper {
  static AuthAccountRole mapRole(AccountRole role) {
    return switch (role) {
      AccountRole.USER => AuthAccountRole.user,
      AccountRole.MODERATOR => AuthAccountRole.moderator,
      AccountRole.ADMIN => AuthAccountRole.admin,
      AccountRole.unknownDefaultOpenApi => AuthAccountRole.unknown,
    };
  }

  static AuthAccountStatus mapStatus(AccountStatus status) {
    return switch (status) {
      AccountStatus.PENDING_VERIFICATION =>
        AuthAccountStatus.pendingVerification,
      AccountStatus.ACTIVE => AuthAccountStatus.active,
      AccountStatus.SUSPENDED => AuthAccountStatus.suspended,
      AccountStatus.BANNED => AuthAccountStatus.banned,
      AccountStatus.DELETED => AuthAccountStatus.deleted,
      AccountStatus.unknownDefaultOpenApi => AuthAccountStatus.unknown,
    };
  }

  static AuthUser toAuthUser(AuthUserView dto) {
    return AuthUser(
      id: dto.id,
      email: dto.email,
      role: mapRole(dto.role),
      status: mapStatus(dto.status),
      emailVerified: dto.emailVerified,
      phoneVerified: dto.phoneVerified,
      hasCompletedProfile: dto.hasCompletedProfile,
      createdAt: dto.createdAt,
    );
  }

  static AuthSession toAuthSession(AuthTokensResponse dto) {
    return AuthSession(
      accessToken: dto.accessToken,
      refreshToken: dto.refreshToken,
      expiresInSeconds: dto.expiresInSeconds,
      user: toAuthUser(dto.user),
    );
  }

  static RegistrationPending toRegistrationPending({
    required RegisterResponse dto,
    required String email,
  }) {
    return RegistrationPending(
      userId: dto.userId,
      email: email,
      status: mapStatus(dto.status),
      verificationExpiresAt: dto.verificationExpiresAt,
    );
  }
}
