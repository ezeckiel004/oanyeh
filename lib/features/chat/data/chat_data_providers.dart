import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/chat_realtime_repository.dart';
import '../domain/repositories/chat_repository.dart';
import 'datasources/chat_realtime_datasource.dart';
import 'datasources/chat_remote_datasource.dart';
import 'repositories/chat_realtime_repository_impl.dart';
import 'repositories/chat_repository_impl.dart';

/// Provides the remote REST chat datasource wired to shared [DioClient],
/// [OanyehApi], and [TokenStorage].
final chatRemoteDataSourceProvider = Provider<ChatRemoteDataSource>((Ref ref) {
  return ChatRemoteDataSource(
    dioClient: ref.watch(dioClientProvider),
    api: ref.watch(oanyehApiProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  );
});

/// Provides the realtime Socket.IO datasource wired to shared [SocketClient].
final chatRealtimeDataSourceProvider = Provider<ChatRealtimeDataSource>((
  Ref ref,
) {
  final datasource = ChatRealtimeDataSource(
    socketClient: ref.watch(socketClientProvider),
  );
  ref.onDispose(() {
    unawaited(datasource.dispose());
  });
  return datasource;
});

/// Provides the [ChatRepository] implementation for chat presentation providers.
final chatRepositoryProvider = Provider<ChatRepository>((Ref ref) {
  return ChatRepositoryImpl(
    remoteDataSource: ref.watch(chatRemoteDataSourceProvider),
  );
});

/// Provides the [ChatRealtimeRepository] implementation for chat presentation providers.
final chatRealtimeRepositoryProvider = Provider<ChatRealtimeRepository>((
  Ref ref,
) {
  return ChatRealtimeRepositoryImpl(
    realtimeDataSource: ref.watch(chatRealtimeDataSourceProvider),
  );
});
