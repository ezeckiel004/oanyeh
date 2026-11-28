import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/safety_repository.dart';
import 'datasources/safety_remote_datasource.dart';
import 'repositories/safety_repository_impl.dart';

/// Provides the remote safety & blocks datasource wired to [DioClient] and [OanyehApi].
final safetyRemoteDataSourceProvider = Provider<SafetyRemoteDataSource>((
  Ref ref,
) {
  return SafetyRemoteDataSource(
    dioClient: ref.watch(dioClientProvider),
    api: ref.watch(oanyehApiProvider),
  );
});

/// Provides the [SafetyRepository] implementation for safety presentation providers.
final safetyRepositoryProvider = Provider<SafetyRepository>((Ref ref) {
  return SafetyRepositoryImpl(
    remoteDataSource: ref.watch(safetyRemoteDataSourceProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  );
});
