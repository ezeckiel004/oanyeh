import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:oanyeh/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_user.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

void main() {
  group('AuthRepositoryImpl', () {
    late InMemoryTokenStorage tokenStorage;

    AuthRepositoryImpl createRepo(MockHttpHandler handler) {
      final adapter = MockDioHttpClientAdapter(handler);
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = adapter;
      final dioClient = DioClient(
        tokenStorage: tokenStorage,
        dio: dio,
      );
      final api = OanyehApi(dio: dioClient.dio);
      final dataSource = AuthRemoteDataSource(dioClient: dioClient, api: api);
      return AuthRepositoryImpl(
        remoteDataSource: dataSource,
        tokenStorage: tokenStorage,
      );
    }

    setUp(() {
      tokenStorage = InMemoryTokenStorage();
    });

    test('register sends YYYY-MM-DD birthDate, normalized email, optional phoneE164, and maps RegisterResponse', () async {
      Map<String, dynamic>? sentPayload;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/auth/register');
        sentPayload = jsonDecode(options.data as String) as Map<String, dynamic>;
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{
            'userId': '11111111-1111-4111-8111-111111111111',
            'status': 'PENDING_VERIFICATION',
            'verificationChannel': 'EMAIL',
            'verificationExpiresAt': '2026-11-28T12:15:00.000Z',
          },
          statusCode: 201,
        );
      });

      final pending = await repo.register(
        email: '  Sarah@Exemple.fr ',
        password: 'MotDePasseTresSur2026!',
        birthDate: DateTime.utc(1997, 5, 14),
        phoneE164: ' +33612345678 ',
        acceptedTermsVersion: '2026-11',
        acceptedPrivacyVersion: '2026-11',
      );

      expect(sentPayload?['email'], 'sarah@exemple.fr');
      expect(sentPayload?['birthDate'], '1997-05-14');
      expect(sentPayload?['phoneE164'], '+33612345678');
      expect(pending.email, 'sarah@exemple.fr');
      expect(pending.status, AuthAccountStatus.pendingVerification);
    });

    test('register omits blank phoneE164 and throws UnexpectedFailure on empty body', () async {
      Map<String, dynamic>? sentPayload;
      final repo = createRepo((RequestOptions options, int _) async {
        sentPayload = jsonDecode(options.data as String) as Map<String, dynamic>;
        return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 201);
      });

      await expectLater(
        () => repo.register(
          email: 'sarah@exemple.fr',
          password: 'MotDePasseTresSur2026!',
          birthDate: DateTime.utc(1997, 5, 14),
          phoneE164: '   ',
          acceptedTermsVersion: '2026-11',
          acceptedPrivacyVersion: '2026-11',
        ),
        throwsA(isA<UnexpectedFailure>()),
      );
      expect(sentPayload?.containsKey('phoneE164'), isFalse);
    });

    test('verifyEmailOtp sends EMAIL channel and persists JWT tokens', () async {
      Map<String, dynamic>? sentPayload;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/auth/verify-contact');
        sentPayload = jsonDecode(options.data as String) as Map<String, dynamic>;
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{
            'accessToken': 'jwt-access-1',
            'refreshToken': 'jwt-refresh-1',
            'expiresInSeconds': 900,
            'user': <String, dynamic>{
              'id': '11111111-1111-4111-8111-111111111111',
              'email': 'sarah@exemple.fr',
              'role': 'USER',
              'status': 'ACTIVE',
              'emailVerified': true,
              'phoneVerified': false,
              'hasCompletedProfile': false,
              'createdAt': '2026-11-28T10:00:00.000Z',
            },
          },
        );
      });

      final session = await repo.verifyEmailOtp(
        email: 'sarah@exemple.fr',
        code: '482910',
      );

      expect(sentPayload?['channel'], 'EMAIL');
      expect(sentPayload?['code'], '482910');
      expect(session.user.emailVerified, isTrue);
      expect(await tokenStorage.readAccessToken(), 'jwt-access-1');
      expect(await tokenStorage.readRefreshToken(), 'jwt-refresh-1');
    });

    test('resendEmailVerification sends EMAIL channel to resend endpoint', () async {
      Map<String, dynamic>? sentPayload;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/auth/resend-verification');
        sentPayload = jsonDecode(options.data as String) as Map<String, dynamic>;
        return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
      });

      await repo.resendEmailVerification(email: ' Sarah@Exemple.fr ');

      expect(sentPayload?['email'], 'sarah@exemple.fr');
      expect(sentPayload?['channel'], 'EMAIL');
    });

    test('login persists tokens on 200 and maps ApiFailure on 401 unauthorized', () async {
      var shouldFail = true;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/auth/login');
        if (shouldFail) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 401,
              'errorCode': 'UNAUTHORIZED',
              'message': 'Identifiants invalides',
              'timestamp': '2026-11-28T10:30:00.000Z',
              'requestId': 'req-1',
            },
            statusCode: 401,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{
            'accessToken': 'jwt-access-login',
            'refreshToken': 'jwt-refresh-login',
            'expiresInSeconds': 900,
            'user': <String, dynamic>{
              'id': '11111111-1111-4111-8111-111111111111',
              'email': 'sarah@exemple.fr',
              'role': 'MODERATOR',
              'status': 'ACTIVE',
              'emailVerified': true,
              'phoneVerified': true,
              'hasCompletedProfile': true,
              'createdAt': '2026-11-28T10:00:00.000Z',
            },
          },
        );
      });

      await expectLater(
        () => repo.login(email: 'sarah@exemple.fr', password: 'wrong'),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.unauthorized,
          ),
        ),
      );

      shouldFail = false;
      final session = await repo.login(
        email: 'Sarah@Exemple.fr',
        password: 'MotDePasseTresSur2026!',
      );
      expect(session.user.role, AuthAccountRole.moderator);
      expect(await tokenStorage.readAccessToken(), 'jwt-access-login');
    });

    test('getMe maps all role and status variants', () async {
      var responseIndex = 0;
      final payloads = <Map<String, dynamic>>[
        <String, dynamic>{
          'id': 'id-1',
          'email': 'admin@exemple.fr',
          'role': 'ADMIN',
          'status': 'SUSPENDED',
          'emailVerified': true,
          'phoneVerified': false,
          'hasCompletedProfile': true,
          'createdAt': '2026-11-28T10:00:00.000Z',
        },
        <String, dynamic>{
          'id': 'id-2',
          'email': 'banned@exemple.fr',
          'role': 'UNKNOWN_ROLE',
          'status': 'BANNED',
          'emailVerified': true,
          'phoneVerified': false,
          'hasCompletedProfile': false,
          'createdAt': '2026-11-28T10:00:00.000Z',
        },
        <String, dynamic>{
          'id': 'id-3',
          'email': 'deleted@exemple.fr',
          'role': 'USER',
          'status': 'DELETED',
          'emailVerified': false,
          'phoneVerified': false,
          'hasCompletedProfile': false,
          'createdAt': '2026-11-28T10:00:00.000Z',
        },
      ];

      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/auth/me');
        return MockDioHttpClientAdapter.jsonResponse(
          payloads[responseIndex++],
        );
      });

      final first = await repo.getMe();
      expect(first.role, AuthAccountRole.admin);
      expect(first.status, AuthAccountStatus.suspended);

      final second = await repo.getMe();
      expect(second.role, AuthAccountRole.unknown);
      expect(second.status, AuthAccountStatus.banned);

      final third = await repo.getMe();
      expect(third.status, AuthAccountStatus.deleted);
    });

    test('restoreSession returns null without tokens, restores on 200, and clears on 401', () async {
      var statusCode = 200;
      final repo = createRepo((RequestOptions options, int _) async {
        if (statusCode == 401) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 401,
              'errorCode': 'TOKEN_EXPIRED',
              'message': 'Expiré',
              'timestamp': '2026-11-28T10:30:00.000Z',
              'requestId': 'req-2',
            },
            statusCode: 401,
          );
        }
        if (statusCode == 500) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 500,
              'errorCode': 'INTERNAL_ERROR',
              'message': 'Erreur',
            },
            statusCode: 500,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'id': 'id-1',
          'email': 'sarah@exemple.fr',
          'role': 'USER',
          'status': 'ACTIVE',
          'emailVerified': true,
          'phoneVerified': false,
          'hasCompletedProfile': true,
          'createdAt': '2026-11-28T10:00:00.000Z',
        });
      });

      expect(await repo.restoreSession(), isNull);

      await tokenStorage.saveTokens(
        accessToken: 'acc-1',
        refreshToken: 'ref-1',
      );
      final restored = await repo.restoreSession();
      expect(restored, isNotNull);
      expect(restored!.user.email, 'sarah@exemple.fr');

      statusCode = 401;
      expect(await repo.restoreSession(), isNull);
      expect(await tokenStorage.hasTokens(), isFalse);

      await tokenStorage.saveTokens(
        accessToken: 'acc-2',
        refreshToken: 'ref-2',
      );
      statusCode = 500;
      await expectLater(
        repo.restoreSession,
        throwsA(isA<ApiFailure>()),
      );
    });

    test('restoreSession keeps tokens and uses cached user on transient timeout or network error', () async {
      var failWithTimeout = false;
      var returnUnauthorized = false;
      final repo = createRepo((RequestOptions options, int _) async {
        if (failWithTimeout) {
          throw DioException.connectionTimeout(
            timeout: const Duration(seconds: 5),
            requestOptions: options,
          );
        }
        if (returnUnauthorized) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 401,
              'errorCode': 'UNAUTHORIZED',
              'message': 'Non autorisé',
            },
            statusCode: 401,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'id': 'id-cached',
          'email': 'persisted@exemple.fr',
          'role': 'USER',
          'status': 'ACTIVE',
          'emailVerified': true,
          'phoneVerified': false,
          'hasCompletedProfile': true,
          'createdAt': '2026-11-28T10:00:00.000Z',
        });
      });

      await tokenStorage.saveTokens(
        accessToken: 'acc-cached',
        refreshToken: 'ref-cached',
      );
      final initial = await repo.restoreSession();
      expect(initial?.user.email, 'persisted@exemple.fr');
      expect(await tokenStorage.readCachedUserJson(), isNotNull);

      failWithTimeout = true;
      final fallback = await repo.restoreSession();
      expect(fallback, isNotNull);
      expect(fallback!.user.email, 'persisted@exemple.fr');
      expect(tokenStorage.clearCallCount, 0);
      expect(await tokenStorage.hasAnyTokens(), isTrue);

      failWithTimeout = false;
      returnUnauthorized = true;
      expect(await repo.restoreSession(), isNull);
      expect(tokenStorage.clearCallCount, greaterThanOrEqualTo(1));
      expect(await tokenStorage.hasAnyTokens(), isFalse);
      expect(await tokenStorage.readCachedUserJson(), isNull);
    });

    test('logout sends refreshToken and logoutAll revokes all sessions while clearing storage', () async {
      await tokenStorage.saveTokens(
        accessToken: 'jwt-access-1',
        refreshToken: 'jwt-refresh-1',
      );

      String? sentRefreshToken;
      var calledLogoutAll = false;
      final repo = createRepo((RequestOptions options, int _) async {
        if (options.path == '/api/v1/auth/logout') {
          final payload =
              jsonDecode(options.data as String) as Map<String, dynamic>;
          sentRefreshToken = payload['refreshToken'] as String?;
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
        }
        if (options.path == '/api/v1/auth/logout-all') {
          calledLogoutAll = true;
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
        }
        return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 404);
      });

      await repo.logout();
      expect(sentRefreshToken, 'jwt-refresh-1');
      expect(await tokenStorage.hasTokens(), isFalse);

      await tokenStorage.saveTokens(
        accessToken: 'jwt-access-2',
        refreshToken: 'jwt-refresh-2',
      );
      await repo.logoutAll();
      expect(calledLogoutAll, isTrue);
      expect(await tokenStorage.hasTokens(), isFalse);
    });
  });
}
