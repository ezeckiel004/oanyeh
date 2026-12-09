import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/revelation_repository.dart';
import 'datasources/revelation_realtime_datasource.dart';
import 'datasources/revelation_remote_datasource.dart';
import 'repositories/revelation_repository_impl.dart';

/// Provides the remote revelation/summary REST datasource.
final revelationRemoteDataSourceProvider = Provider<RevelationRemoteDataSource>(
  (Ref ref) {
    return RevelationRemoteDataSource(
      dioClient: ref.watch(dioClientProvider),
      api: ref.watch(oanyehApiProvider),
    );
  },
);

/// Provides the Socket.IO realtime datasource for `journey.summary_ready`.
final revelationRealtimeDataSourceProvider =
    Provider<RevelationRealtimeDataSource>((Ref ref) {
  final datasource = RevelationRealtimeDataSource(
    socketClient: ref.watch(socketClientProvider),
  );
  ref.onDispose(() {
    unawaited(datasource.dispose());
  });
  return datasource;
});

/// Provides [RevelationRepository] for revelation presentation providers.
final revelationRepositoryProvider = Provider<RevelationRepository>((Ref ref) {
  return RevelationRepositoryImpl(
    remoteDataSource: ref.watch(revelationRemoteDataSourceProvider),
    realtimeDataSource: ref.watch(revelationRealtimeDataSourceProvider),
  );
});
