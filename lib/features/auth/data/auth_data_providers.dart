import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/auth_repository.dart';
import 'datasources/auth_remote_datasource.dart';
import 'repositories/auth_repository_impl.dart';

/// Provides the remote auth datasource wired to shared [DioClient] and [OanyehApi].
final authRemoteDataSourceProvider = Provider<AuthRemoteDataSource>((Ref ref) {
  return AuthRemoteDataSource(
    dioClient: ref.watch(dioClientProvider),
    api: ref.watch(oanyehApiProvider),
  );
});

/// Provides the [AuthRepository] implementation for auth presentation providers.
final authRepositoryProvider = Provider<AuthRepository>((Ref ref) {
  return AuthRepositoryImpl(
    remoteDataSource: ref.watch(authRemoteDataSourceProvider),
    tokenStorage: ref.watch(tokenStorageProvider),
  );
});
