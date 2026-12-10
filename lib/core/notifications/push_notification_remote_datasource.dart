import '../api/dio_client.dart';

/// REST datasource registering/unregistering FCM tokens against `/api/v1/notifications/device-tokens`.
class PushNotificationRemoteDataSource {
  PushNotificationRemoteDataSource({required this.dioClient});

  final DioClient dioClient;

  Future<void> registerDeviceToken({
    required String token,
    required String platform,
  }) {
    return dioClient.runGuarded((dio) async {
      await dio.post<void>(
        '/api/v1/notifications/device-tokens',
        data: <String, String>{
          'token': token,
          'platform': platform,
        },
      );
    });
  }

  Future<void> unregisterDeviceToken({required String token}) {
    return dioClient.runGuarded((dio) async {
      await dio.delete<void>(
        '/api/v1/notifications/device-tokens',
        data: <String, String>{'token': token},
      );
    });
  }
}
