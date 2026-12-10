import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../app/router/app_router.dart';
import 'api/dio_client.dart';
import 'realtime/socket_client.dart';
import 'storage/secure_token_storage.dart';

/// Provides encrypted token persistence for auth and API interceptors.
final tokenStorageProvider = Provider<TokenStorage>(
  (Ref ref) => SecureTokenStorage(),
);

/// Provides the shared configured [DioClient] with Bearer auth & 401 refresh.
final dioClientProvider = Provider<DioClient>((Ref ref) {
  final storage = ref.watch(tokenStorageProvider);
  return DioClient(
    tokenStorage: storage,
    onSessionExpired: () {
      ref.read(authSessionProvider.notifier).setAuthenticated(false);
    },
  );
});

/// Provides the generated OpenAPI client wired to [DioClient.dio].
final oanyehApiProvider = Provider<OanyehApi>((Ref ref) {
  final dioClient = ref.watch(dioClientProvider);
  return OanyehApi(dio: dioClient.dio);
});

/// Provides the shared Socket.IO client for `/realtime`.
final socketClientProvider = Provider<SocketClient>((Ref ref) {
  final storage = ref.watch(tokenStorageProvider);
  final client = SocketClient(tokenStorage: storage);
  ref.onDispose(() {
    client.dispose();
  });
  return client;
});
