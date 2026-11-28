import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/discovery_repository.dart';
import 'datasources/discovery_remote_datasource.dart';
import 'repositories/discovery_repository_impl.dart';

/// Provides the remote discovery datasource wired to shared [DioClient] and [OanyehApi].
final discoveryRemoteDataSourceProvider = Provider<DiscoveryRemoteDataSource>((
  Ref ref,
) {
  return DiscoveryRemoteDataSource(
    dioClient: ref.watch(dioClientProvider),
    api: ref.watch(oanyehApiProvider),
  );
});

/// Provides the [DiscoveryRepository] implementation for discovery presentation providers.
final discoveryRepositoryProvider = Provider<DiscoveryRepository>((Ref ref) {
  return DiscoveryRepositoryImpl(
    remoteDataSource: ref.watch(discoveryRemoteDataSourceProvider),
  );
});
