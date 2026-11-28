import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/profile_repository.dart';
import 'datasources/profile_remote_datasource.dart';
import 'repositories/profile_repository_impl.dart';

/// Provides the remote profile datasource wired to shared [DioClient] and [OanyehApi].
final profileRemoteDataSourceProvider = Provider<ProfileRemoteDataSource>((
  Ref ref,
) {
  return ProfileRemoteDataSource(
    dioClient: ref.watch(dioClientProvider),
    api: ref.watch(oanyehApiProvider),
  );
});

/// Provides the [ProfileRepository] implementation for profile presentation providers.
final profileRepositoryProvider = Provider<ProfileRepository>((Ref ref) {
  return ProfileRepositoryImpl(
    remoteDataSource: ref.watch(profileRemoteDataSourceProvider),
  );
});
