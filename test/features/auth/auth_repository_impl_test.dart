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

    test('register sends normalized email and returns RegistrationPending', () async {
      String? sentEmail;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/auth/register');
        final payload = jsonDecode(options.data as String) as Map<String, dynamic>;
        sentEmail = payload['email'] as String?;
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
        acceptedTermsVersion: '2026-11',
        acceptedPrivacyVersion: '2026-11',
      );

      expect(sentEmail, 'sarah@exemple.fr');
      expect(pending.email, 'sarah@exemple.fr');
      expect(pending.status, AuthAccountStatus.pendingVerification);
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

    test('login maps ApiFailure on 401 unauthorized', () async {
      final repo = createRepo((RequestOptions options, int _) async {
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
    });

    test('logout sends refreshToken and clears TokenStorage', () async {
      await tokenStorage.saveTokens(
        accessToken: 'jwt-access-1',
        refreshToken: 'jwt-refresh-1',
      );

      String? sentRefreshToken;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/auth/logout');
        final payload = jsonDecode(options.data as String) as Map<String, dynamic>;
        sentRefreshToken = payload['refreshToken'] as String?;
        return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
      });

      await repo.logout();

      expect(sentRefreshToken, 'jwt-refresh-1');
      expect(await tokenStorage.hasTokens(), isFalse);
    });
  });
}
