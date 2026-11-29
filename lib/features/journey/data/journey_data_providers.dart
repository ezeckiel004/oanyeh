import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/journey_repository.dart';
import 'datasources/journey_realtime_datasource.dart';
import 'datasources/journey_remote_datasource.dart';
import 'repositories/journey_repository_impl.dart';

/// Provides the remote journey REST datasource wired to [DioClient] and [OanyehApi].
final journeyRemoteDataSourceProvider = Provider<JourneyRemoteDataSource>((
  Ref ref,
) {
  return JourneyRemoteDataSource(
    dioClient: ref.watch(dioClientProvider),
    api: ref.watch(oanyehApiProvider),
  );
});

/// Provides the Socket.IO realtime datasource for `journey.*` events.
final journeyRealtimeDataSourceProvider = Provider<JourneyRealtimeDataSource>((
  Ref ref,
) {
  final datasource = JourneyRealtimeDataSource(
    socketClient: ref.watch(socketClientProvider),
  );
  ref.onDispose(() {
    unawaited(datasource.dispose());
  });
  return datasource;
});

/// Provides [JourneyRepository] for journey presentation providers.
final journeyRepositoryProvider = Provider<JourneyRepository>((Ref ref) {
  return JourneyRepositoryImpl(
    remoteDataSource: ref.watch(journeyRemoteDataSourceProvider),
    realtimeDataSource: ref.watch(journeyRealtimeDataSourceProvider),
  );
});
