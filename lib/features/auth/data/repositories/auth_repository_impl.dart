import 'dart:convert';

import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/error/app_failure.dart';
import '../../../../core/storage/secure_token_storage.dart';
import '../../domain/entities/auth_session.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/entities/registration_pending.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../mappers/auth_mapper.dart';

/// Concrete [AuthRepository] backed by [AuthRemoteDataSource] and [TokenStorage].
class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  final AuthRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  @override
  Future<RegistrationPending> register({
    required String email,
    required String password,
    required DateTime birthDate,
    String? phoneE164,
    required String acceptedTermsVersion,
    required String acceptedPrivacyVersion,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final trimmedPhone = phoneE164?.trim();
    final dto = await remoteDataSource.register(
      RegisterRequest(
        email: normalizedEmail,
        phoneE164: (trimmedPhone == null || trimmedPhone.isEmpty)
            ? null
            : trimmedPhone,
        password: password,
        birthDate: DateTime.utc(birthDate.year, birthDate.month, birthDate.day),
        acceptedTermsVersion: acceptedTermsVersion,
        acceptedPrivacyVersion: acceptedPrivacyVersion,
      ),
    );
    return AuthMapper.toRegistrationPending(dto: dto, email: normalizedEmail);
  }

  @override
  Future<AuthSession> verifyEmailOtp({
    required String email,
    required String code,
  }) async {
    final normalizedEmail = email.trim().toLowerCase();
    final dto = await remoteDataSource.verifyEmailOtp(
      email: normalizedEmail,
      code: code.trim(),
    );
    final session = AuthMapper.toAuthSession(dto);
    await tokenStorage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    await _cacheUser(session.user);
    return session;
  }

  @override
  Future<void> resendEmailVerification({required String email}) {
    return remoteDataSource.resendEmailVerification(
      email: email.trim().toLowerCase(),
    );
  }

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    final dto = await remoteDataSource.login(
      LoginRequest(
        email: email.trim().toLowerCase(),
        password: password,
      ),
    );
    final session = AuthMapper.toAuthSession(dto);
    await tokenStorage.saveTokens(
      accessToken: session.accessToken,
      refreshToken: session.refreshToken,
    );
    await _cacheUser(session.user);
    return session;
  }

  @override
  Future<AuthSession?> restoreSession() async {
    final bool hasTokens;
    try {
      hasTokens = await tokenStorage.hasAnyTokens();
    } on Exception {
      return null;
    }
    if (!hasTokens) {
      return null;
    }

    try {
      final user = await getMe();
      final accessToken = await tokenStorage.readAccessToken();
      final refreshToken = await tokenStorage.readRefreshToken();
      if ((accessToken == null || accessToken.isEmpty) &&
          (refreshToken == null || refreshToken.isEmpty)) {
        await tokenStorage.clear();
        return null;
      }
      return AuthSession(
        accessToken: accessToken ?? '',
        refreshToken: refreshToken ?? '',
        expiresInSeconds: 900,
        user: user,
      );
    } on ApiFailure catch (failure) {
      if (failure.statusCode == 401 ||
          failure.code == ApiErrorCode.unauthorized ||
          failure.code == ApiErrorCode.tokenExpired ||
          failure.code == ApiErrorCode.refreshTokenReused) {
        await tokenStorage.clear();
        return null;
      }
      final fallback = await _restoreCachedSession();
      if (fallback != null) {
        return fallback;
      }
      rethrow;
    } on AppFailure {
      final fallback = await _restoreCachedSession();
      if (fallback != null) {
        return fallback;
      }
      rethrow;
    }
  }

  @override
  Future<AuthUser> getMe() async {
    final dto = await remoteDataSource.getMe();
    final user = AuthMapper.toAuthUser(dto);
    await _cacheUser(user);
    return user;
  }

  Future<void> _cacheUser(AuthUser user) async {
    final encoded = jsonEncode(<String, Object?>{
      'id': user.id,
      'email': user.email,
      'role': user.role.name,
      'status': user.status.name,
      'emailVerified': user.emailVerified,
      'phoneVerified': user.phoneVerified,
      'hasCompletedProfile': user.hasCompletedProfile,
      'createdAt': user.createdAt.toUtc().toIso8601String(),
    });
    await tokenStorage.saveCachedUserJson(encoded);
  }

  Future<AuthSession?> _restoreCachedSession() async {
    final cachedJson = await tokenStorage.readCachedUserJson();
    if (cachedJson == null || cachedJson.isEmpty) {
      return null;
    }
    try {
      final raw = jsonDecode(cachedJson);
      if (raw is! Map<String, dynamic>) {
        return null;
      }
      final accessToken = await tokenStorage.readAccessToken() ?? '';
      final refreshToken = await tokenStorage.readRefreshToken() ?? '';
      if (accessToken.isEmpty && refreshToken.isEmpty) {
        return null;
      }
      final roleName = raw['role']?.toString() ?? 'unknown';
      final statusName = raw['status']?.toString() ?? 'unknown';
      final user = AuthUser(
        id: raw['id']?.toString() ?? '',
        email: raw['email']?.toString() ?? '',
        role: AuthAccountRole.values.firstWhere(
          (AuthAccountRole e) => e.name == roleName,
          orElse: () => AuthAccountRole.unknown,
        ),
        status: AuthAccountStatus.values.firstWhere(
          (AuthAccountStatus e) => e.name == statusName,
          orElse: () => AuthAccountStatus.unknown,
        ),
        emailVerified: raw['emailVerified'] == true,
        phoneVerified: raw['phoneVerified'] == true,
        hasCompletedProfile: raw['hasCompletedProfile'] == true,
        createdAt: DateTime.tryParse(raw['createdAt']?.toString() ?? '') ??
            DateTime.now().toUtc(),
      );
      if (user.id.isEmpty || user.email.isEmpty) {
        return null;
      }
      return AuthSession(
        accessToken: accessToken,
        refreshToken: refreshToken,
        expiresInSeconds: 900,
        user: user,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> logout() async {
    try {
      final refreshToken = await tokenStorage.readRefreshToken();
      if (refreshToken != null && refreshToken.isNotEmpty) {
        await remoteDataSource.logout(refreshToken: refreshToken);
      }
    } finally {
      await tokenStorage.clear();
    }
  }

  @override
  Future<void> logoutAll() async {
    try {
      await remoteDataSource.logoutAll();
    } finally {
      await tokenStorage.clear();
    }
  }
}
