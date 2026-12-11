import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

void main() {
  group('DioClient & AuthRefreshInterceptor', () {
    test(
      'attaches Bearer token and X-Request-Id, and skips auth header on login',
      () async {
        final storage = InMemoryTokenStorage(
          accessToken: 'access-1',
          refreshToken: 'refresh-1',
        );
        final dio = Dio(BaseOptions(baseUrl: 'https://api.test'));
        final adapter = MockDioHttpClientAdapter((options, _) async {
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'ok': true,
          });
        });
        dio.httpClientAdapter = adapter;

        final client = DioClient(tokenStorage: storage, dio: dio);
        await client.dio.get<Map<String, dynamic>>('/api/v1/profile/me');
        await client.dio.post<Map<String, dynamic>>(
          '/api/v1/auth/login',
          data: <String, dynamic>{'email': 'a@b.fr', 'password': 'secret'},
        );

        expect(adapter.recordedRequests, hasLength(2));
        final profileReq = adapter.recordedRequests[0];
        expect(profileReq.headers['Authorization'], 'Bearer access-1');
        expect(profileReq.headers['X-Request-Id'], isNotEmpty);

        final loginReq = adapter.recordedRequests[1];
        expect(loginReq.headers.containsKey('Authorization'), isFalse);
        expect(loginReq.headers['X-Request-Id'], isNotEmpty);
      },
    );

    test(
      'refreshes once across concurrent 401 burst and retries all requests',
      () async {
        final storage = InMemoryTokenStorage(
          accessToken: 'expired-access',
          refreshToken: 'refresh-1',
        );

        final mainDio = Dio(BaseOptions(baseUrl: 'https://api.test'));
        final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.test'));

        var refreshCalls = 0;
        final refreshCompleter = Completer<void>();

        mainDio.httpClientAdapter = MockDioHttpClientAdapter((
          options,
          _,
        ) async {
          if (options.headers['Authorization'] == 'Bearer fresh-access') {
            return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
              'path': options.path,
              'status': 'ok',
            });
          }
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 401,
              'errorCode': 'TOKEN_EXPIRED',
              'message': 'Expiré',
              'timestamp': '2026-11-28T10:30:00.000Z',
              'requestId': 'req-401',
            },
            statusCode: 401,
          );
        });

        refreshDio.httpClientAdapter = MockDioHttpClientAdapter((
          options,
          _,
        ) async {
          refreshCalls++;
          expect(options.path, '/api/v1/auth/refresh');
          expect(options.data, <String, dynamic>{'refreshToken': 'refresh-1'});
          if (!refreshCompleter.isCompleted) {
            refreshCompleter.complete();
          }
          await Future<void>.delayed(const Duration(milliseconds: 20));
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'accessToken': 'fresh-access',
            'refreshToken': 'fresh-refresh',
            'expiresInSeconds': 900,
          });
        });

        final client = DioClient(
          tokenStorage: storage,
          dio: mainDio,
          refreshDio: refreshDio,
        );

        final responses = await Future.wait<Response<Map<String, dynamic>>>(
          <Future<Response<Map<String, dynamic>>>>[
            client.dio.get<Map<String, dynamic>>('/api/v1/profile/me'),
            client.dio.get<Map<String, dynamic>>('/api/v1/matching/matches'),
            client.dio.get<Map<String, dynamic>>('/api/v1/journeys'),
          ],
        );

        expect(refreshCalls, 1);
        expect(await storage.readAccessToken(), 'fresh-access');
        expect(await storage.readRefreshToken(), 'fresh-refresh');
        expect(
          responses.map((r) => r.data?['path']).toList(),
          <String>[
            '/api/v1/profile/me',
            '/api/v1/matching/matches',
            '/api/v1/journeys',
          ],
        );
      },
    );

    test(
      'clears tokens and triggers onSessionExpired when refresh fails',
      () async {
        final storage = InMemoryTokenStorage(
          accessToken: 'expired-access',
          refreshToken: 'reused-refresh',
        );
        final mainDio = Dio(BaseOptions(baseUrl: 'https://api.test'));
        final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.test'));
        var sessionExpiredCalls = 0;

        mainDio.httpClientAdapter = MockDioHttpClientAdapter(
          (_, _) async => MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 401,
              'errorCode': 'TOKEN_EXPIRED',
              'message': 'Expiré',
              'timestamp': '2026-11-28T10:30:00.000Z',
              'requestId': 'req-1',
            },
            statusCode: 401,
          ),
        );

        refreshDio.httpClientAdapter = MockDioHttpClientAdapter(
          (_, _) async => MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 401,
              'errorCode': 'REFRESH_TOKEN_REUSED',
              'message': 'Session révoquée',
              'timestamp': '2026-11-28T10:30:00.000Z',
              'requestId': 'req-2',
            },
            statusCode: 401,
          ),
        );

        final client = DioClient(
          tokenStorage: storage,
          dio: mainDio,
          refreshDio: refreshDio,
          onSessionExpired: () => sessionExpiredCalls++,
        );

        await expectLater(
          client.dio.get<Map<String, dynamic>>('/api/v1/profile/me'),
          throwsA(
            isA<DioException>().having(
              (e) => e.response?.statusCode,
              'statusCode',
              401,
            ),
          ),
        );

        expect(sessionExpiredCalls, 1);
        expect(storage.clearCallCount, 1);
        expect(await storage.readAccessToken(), isNull);
        expect(await storage.readRefreshToken(), isNull);
      },
    );

    test('does not loop when retried request still returns 401', () async {
      final storage = InMemoryTokenStorage(
        accessToken: 'expired-access',
        refreshToken: 'refresh-1',
      );
      final mainDio = Dio(BaseOptions(baseUrl: 'https://api.test'));
      final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.test'));
      var mainCalls = 0;
      var refreshCalls = 0;

      mainDio.httpClientAdapter = MockDioHttpClientAdapter((_, _) async {
        mainCalls++;
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{'errorCode': 'UNAUTHORIZED'},
          statusCode: 401,
        );
      });

      refreshDio.httpClientAdapter = MockDioHttpClientAdapter((_, _) async {
        refreshCalls++;
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'accessToken': 'fresh-access',
          'refreshToken': 'fresh-refresh',
        });
      });

      final client = DioClient(
        tokenStorage: storage,
        dio: mainDio,
        refreshDio: refreshDio,
      );

      await expectLater(
        client.dio.get<Map<String, dynamic>>('/api/v1/auth/me'),
        throwsA(isA<DioException>()),
      );

      expect(refreshCalls, 1);
      expect(mainCalls, 2);
    });

    test(
      'preserves tokens and skips onSessionExpired when refresh fails on timeout',
      () async {
        final storage = InMemoryTokenStorage(
          accessToken: 'expired-access',
          refreshToken: 'refresh-1',
        );
        final mainDio = Dio(BaseOptions(baseUrl: 'https://api.test'));
        final refreshDio = Dio(BaseOptions(baseUrl: 'https://api.test'));
        var sessionExpiredCalls = 0;

        mainDio.httpClientAdapter = MockDioHttpClientAdapter((_, _) async {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{'errorCode': 'TOKEN_EXPIRED'},
            statusCode: 401,
          );
        });

        refreshDio.httpClientAdapter = MockDioHttpClientAdapter((options, _) {
          throw DioException.receiveTimeout(
            timeout: const Duration(seconds: 45),
            requestOptions: options,
          );
        });

        final client = DioClient(
          tokenStorage: storage,
          dio: mainDio,
          refreshDio: refreshDio,
          onSessionExpired: () => sessionExpiredCalls++,
        );

        await expectLater(
          client.dio.get<Map<String, dynamic>>('/api/v1/auth/me'),
          throwsA(isA<DioException>()),
        );

        expect(sessionExpiredCalls, 0);
        expect(storage.clearCallCount, 0);
        expect(await storage.readAccessToken(), 'expired-access');
        expect(await storage.readRefreshToken(), 'refresh-1');
      },
    );

    test(
      'omits Content-Type on bodyless GET and sets JSON Content-Type on POST',
      () async {
        final storage = InMemoryTokenStorage(
          accessToken: 'access-1',
          refreshToken: 'refresh-1',
        );
        final dio = Dio(
          BaseOptions(
            baseUrl: 'https://api.test',
            headers: const <String, Object?>{'Accept': 'application/json'},
          ),
        );
        final adapter = MockDioHttpClientAdapter((options, _) async {
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'ok': true,
          });
        });
        dio.httpClientAdapter = adapter;

        final client = DioClient(tokenStorage: storage, dio: dio);
        await client.dio.get<Map<String, dynamic>>('/api/v1/profile/reference-data');
        await client.dio.post<Map<String, dynamic>>(
          '/api/v1/auth/login',
          data: <String, dynamic>{'email': 'a@b.fr', 'password': 'secret'},
        );

        expect(adapter.recordedRequests, hasLength(2));
        final getReq = adapter.recordedRequests[0];
        expect(getReq.headers.containsKey('Content-Type'), isFalse);
        expect(getReq.contentType, isNull);

        final postReq = adapter.recordedRequests[1];
        expect(postReq.contentType, contains('application/json'));
      },
    );

    test(
      'retries transient connectionError once for GET but not for POST',
      () async {
        final storage = InMemoryTokenStorage(
          accessToken: 'access-1',
          refreshToken: 'refresh-1',
        );
        final dio = Dio(BaseOptions(baseUrl: 'https://api.test'));
        var getAttempts = 0;
        var postAttempts = 0;

        dio.httpClientAdapter = MockDioHttpClientAdapter((options, _) async {
          if (options.method == 'GET') {
            getAttempts++;
            if (getAttempts == 1) {
              throw DioException.connectionError(
                requestOptions: options,
                reason: 'transient wake-up hiccup',
              );
            }
            return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
              'ok': true,
            });
          }
          postAttempts++;
          throw DioException.connectionError(
            requestOptions: options,
            reason: 'transient post error',
          );
        });

        final client = DioClient(
          tokenStorage: storage,
          dio: dio,
          getRetryDelay: Duration.zero,
        );

        final getResponse = await client.dio.get<Map<String, dynamic>>(
          '/api/v1/profile/reference-data',
        );
        expect(getResponse.data?['ok'], isTrue);
        expect(getAttempts, 2);

        await expectLater(
          client.dio.post<Map<String, dynamic>>(
            '/api/v1/auth/register',
            data: <String, dynamic>{'email': 'a@b.fr'},
          ),
          throwsA(
            isA<DioException>().having(
              (DioException e) => e.type,
              'type',
              DioExceptionType.connectionError,
            ),
          ),
        );
        expect(postAttempts, 1);
      },
    );
  });
}
