import 'package:dio/dio.dart';
import 'package:oanyeh/features/profile/domain/entities/country_option.dart';

abstract interface class LocationLookupService {
  Future<List<CitySuggestion>> searchCities({
    required String query,
    required String countryCode,
  });
}

class OpenMeteoLocationLookupService implements LocationLookupService {
  OpenMeteoLocationLookupService({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: 'https://geocoding-api.open-meteo.com',
              connectTimeout: const Duration(seconds: 6),
              receiveTimeout: const Duration(seconds: 6),
            ),
          );

  final Dio _dio;

  @override
  Future<List<CitySuggestion>> searchCities({
    required String query,
    required String countryCode,
  }) async {
    final trimmed = query.trim();
    if (trimmed.length < 2) {
      return const <CitySuggestion>[];
    }

    final normalizedCountry = countryCode.trim().toUpperCase();
    final response = await _dio.get<Map<String, dynamic>>(
      '/v1/search',
      queryParameters: <String, dynamic>{
        'name': trimmed,
        'count': 12,
        'language': 'fr',
        'format': 'json',
        if (normalizedCountry.length == 2) 'countryCode': normalizedCountry,
      },
    );

    final data = response.data;
    if (data == null) {
      return const <CitySuggestion>[];
    }

    final rawResults = data['results'];
    if (rawResults is! List) {
      return const <CitySuggestion>[];
    }

    final seen = <String>{};
    final results = <CitySuggestion>[];

    for (final item in rawResults) {
      if (item is! Map<String, dynamic>) {
        continue;
      }
      final name = (item['name'] as String?)?.trim() ?? '';
      final code = (item['country_code'] as String?)?.trim().toUpperCase() ?? '';
      if (name.isEmpty) {
        continue;
      }
      if (normalizedCountry.length == 2 &&
          code.isNotEmpty &&
          code != normalizedCountry) {
        continue;
      }
      final admin1 = (item['admin1'] as String?)?.trim();
      final dedupKey = '${name.toLowerCase()}|${(admin1 ?? '').toLowerCase()}';
      if (!seen.add(dedupKey)) {
        continue;
      }
      results.add(
        CitySuggestion(
          name: name,
          countryCode: code.isNotEmpty ? code : normalizedCountry,
          region: (admin1 != null && admin1.isNotEmpty) ? admin1 : null,
          latitude: (item['latitude'] as num?)?.toDouble(),
          longitude: (item['longitude'] as num?)?.toDouble(),
        ),
      );
    }

    return results;
  }
}
