import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/notifications/push_notification_gateway.dart';
import 'package:oanyeh/core/notifications/push_notification_payload.dart';
import 'package:oanyeh/core/notifications/push_notification_remote_datasource.dart';
import 'package:oanyeh/core/notifications/push_notification_service.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

class FakePushNotificationGateway implements PushNotificationGateway {
  final StreamController<String> tokenRefreshController =
      StreamController<String>.broadcast();
  final StreamController<PushNotificationMessage> foregroundController =
      StreamController<PushNotificationMessage>.broadcast();
  final StreamController<PushNotificationMessage> openedController =
      StreamController<PushNotificationMessage>.broadcast();

  String? tokenToReturn = 'fcm-token-valid-1234567890-abcdef';
  PushNotificationMessage? initialMessageToReturn;
  bool initializedResult = true;

  @override
  String get platformWireName => 'ANDROID';

  @override
  Future<bool> ensureInitialized() async => initializedResult;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<String?> getToken() async => tokenToReturn;

  @override
  Stream<String> get onTokenRefresh => tokenRefreshController.stream;

  @override
  Stream<PushNotificationMessage> get onForegroundMessage =>
      foregroundController.stream;

  @override
  Stream<PushNotificationMessage> get onNotificationOpened =>
      openedController.stream;

  @override
  Future<PushNotificationMessage?> getInitialMessage() async =>
      initialMessageToReturn;

  Future<void> close() async {
    await tokenRefreshController.close();
    await foregroundController.close();
    await openedController.close();
  }
}

void main() {
  group('PushNotificationMessage route sanitization & PushNotificationService', () {
    test('allows only safe internal routes and rejects external URLs', () {
      expect(
        PushNotificationMessage.trySanitizeInternalRoute('/matches'),
        '/matches',
      );
      expect(
        PushNotificationMessage.trySanitizeInternalRoute('/conversations/c-1'),
        '/conversations/c-1',
      );
      expect(
        PushNotificationMessage.trySanitizeInternalRoute(
          '/journeys/j-1/tiers/2/revelation',
        ),
        '/journeys/j-1/tiers/2/revelation',
      );

      expect(
        PushNotificationMessage.trySanitizeInternalRoute('https://evil.test'),
        isNull,
      );
      expect(
        PushNotificationMessage.trySanitizeInternalRoute('//evil.test'),
        isNull,
      );
      expect(
        PushNotificationMessage.trySanitizeInternalRoute('/journeys/../admin'),
        isNull,
      );
      expect(
        PushNotificationMessage.trySanitizeInternalRoute('/unknown/path'),
        isNull,
      );
    });

    test('registers token, refreshes token, handles taps/foreground messages, and unregisters on logout', () async {
      final storage = InMemoryTokenStorage(
        accessToken: 'jwt-1',
        refreshToken: 'ref-1',
      );
      final recordedRequests = <Map<String, dynamic>>[];

      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = MockDioHttpClientAdapter(
          (RequestOptions options, int _) async {
            recordedRequests.add(<String, dynamic>{
              'method': options.method,
              'path': options.path,
              'data': options.data,
            });
            return MockDioHttpClientAdapter.jsonResponse(
              options.method == 'POST'
                  ? <String, dynamic>{'registered': true, 'platform': 'ANDROID'}
                  : null,
              statusCode: options.method == 'POST' ? 201 : 204,
            );
          },
        );
      final dioClient = DioClient(tokenStorage: storage, dio: dio);
      final gateway = FakePushNotificationGateway()
        ..initialMessageToReturn = PushNotificationMessage.fromRaw(
          title: 'Nouveau match mutuel !',
          body: 'Ouvert !',
          data: <String, dynamic>{'route': '/matches', 'type': 'MATCH_CREATED'},
        );

      final service = PushNotificationService(
        gateway: gateway,
        remoteDataSource: PushNotificationRemoteDataSource(dioClient: dioClient),
      );
      addTearDown(() async {
        await service.dispose();
        await gateway.close();
      });

      final navigatedRoutes = <String>[];
      final foregroundEvents = <PushNotificationMessage>[];
      final sub = service.foregroundMessages.listen(foregroundEvents.add);
      addTearDown(sub.cancel);

      await service.syncAuthenticatedSession(onNavigate: navigatedRoutes.add);

      // Initial token registered & initial launch route triggered
      expect(recordedRequests.length, 1);
      expect(recordedRequests[0]['method'], 'POST');
      expect(recordedRequests[0]['path'], '/api/v1/notifications/device-tokens');
      expect(recordedRequests[0]['data'], <String, String>{
        'token': 'fcm-token-valid-1234567890-abcdef',
        'platform': 'ANDROID',
      });
      expect(navigatedRoutes, <String>['/matches']);

      // Foreground event forwards to stream
      gateway.foregroundController.add(
        PushNotificationMessage.fromRaw(
          title: 'Message de Sarah',
          body: 'Vous avez reçu un nouveau message.',
          data: <String, dynamic>{'route': '/conversations/conv-9'},
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(foregroundEvents.length, 1);
      expect(foregroundEvents.single.route, '/conversations/conv-9');

      // Notification tap navigates to safe route
      gateway.openedController.add(
        PushNotificationMessage.fromRaw(
          title: 'Palier 2 révélé !',
          data: <String, dynamic>{'route': '/journeys/j-9/tiers/2/revelation'},
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(navigatedRoutes.last, '/journeys/j-9/tiers/2/revelation');

      // Token refresh re-registers newest token
      gateway.tokenRefreshController.add('fcm-token-refreshed-9876543210');
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(recordedRequests.length, 2);
      expect(recordedRequests[1]['data'], <String, String>{
        'token': 'fcm-token-refreshed-9876543210',
        'platform': 'ANDROID',
      });

      // Logout unregisters latest token
      await service.unregisterCurrentDevice();
      expect(recordedRequests.length, 3);
      expect(recordedRequests[2]['method'], 'DELETE');
      expect(recordedRequests[2]['path'], '/api/v1/notifications/device-tokens');
      expect(recordedRequests[2]['data'], <String, String>{
        'token': 'fcm-token-refreshed-9876543210',
      });
    });
  });
}
