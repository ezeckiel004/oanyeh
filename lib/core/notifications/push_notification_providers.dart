import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core_providers.dart';
import 'push_notification_gateway.dart';
import 'push_notification_remote_datasource.dart';
import 'push_notification_service.dart';

final pushNotificationGatewayProvider = Provider<PushNotificationGateway>(
  (Ref ref) => FirebasePushNotificationGateway(),
);

final pushNotificationRemoteDataSourceProvider =
    Provider<PushNotificationRemoteDataSource>((Ref ref) {
  return PushNotificationRemoteDataSource(
    dioClient: ref.watch(dioClientProvider),
  );
});

final pushNotificationServiceProvider = Provider<PushNotificationService>((
  Ref ref,
) {
  final service = PushNotificationService(
    gateway: ref.watch(pushNotificationGatewayProvider),
    remoteDataSource: ref.watch(pushNotificationRemoteDataSourceProvider),
  );
  ref.onDispose(() {
    unawaited(service.dispose());
  });
  return service;
});
