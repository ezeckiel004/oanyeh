import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/core_providers.dart';
import '../domain/repositories/profile_repository.dart';
import 'datasources/location_lookup_datasource.dart';
import 'datasources/profile_remote_datasource.dart';
import 'repositories/profile_repository_impl.dart';

export '../domain/entities/country_option.dart' show CitySuggestion, CountryOption;
export 'datasources/location_lookup_datasource.dart' show LocationLookupService;

/// Provides the [LocationLookupService] for interactive city autocompletion.
final locationLookupServiceProvider = Provider<LocationLookupService>((Ref ref) {
  return OpenMeteoLocationLookupService();
});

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
