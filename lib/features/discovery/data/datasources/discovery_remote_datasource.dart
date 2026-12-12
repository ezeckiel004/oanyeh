import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';

/// Remote datasource calling `/api/v1/matching/*` via [MatchingApi] and
/// `/api/v1/profile/me` + `/api/v1/profile/reference-data` via [ProfileApi].
class DiscoveryRemoteDataSource {
  DiscoveryRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
  })  : _matchingApi = api.getMatchingApi(),
        _profileApi = api.getProfileApi();

  final DioClient dioClient;
  final MatchingApi _matchingApi;
  final ProfileApi _profileApi;

  Future<DailySuggestionsResponse> getDailySuggestions({
    int page = 1,
    int limit = 20,
    LocationFilterMode? locationMode,
    int? radiusKm,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _matchingApi.matchingGetDailySuggestions(
        page: page,
        limit: limit,
        locationMode: locationMode,
        radiusKm: radiusKm,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty matching/suggestions response',
        );
      }
      return data;
    });
  }

  Future<SubmitDecisionResponse> submitDecision(
    SubmitDecisionRequest request, {
    bool fromSearch = false,
  }) {
    return dioClient.runGuarded((_) async {
      if (fromSearch) {
        final response = await dioClient.dio.post<Map<String, dynamic>>(
          '/api/v1/matching/decisions',
          data: <String, dynamic>{
            'targetUserId': request.targetUserId,
            'decision': request.decision.name,
            'mode': request.mode.name,
            'fromSearch': true,
          },
        );
        final json = response.data;
        if (json == null) {
          throw const AppFailure.unexpected(
            detail: 'Empty matching/decisions response',
          );
        }
        return SubmitDecisionResponse.fromJson(json);
      }

      final response = await _matchingApi.matchingSubmitDecision(
        submitDecisionRequest: request,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty matching/decisions response',
        );
      }
      return data;
    });
  }

  Future<MatchListResponse> listMatches({
    int page = 1,
    int limit = 20,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _matchingApi.matchingListMatches(
        page: page,
        limit: limit,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty matching/matches response',
        );
      }
      return data;
    });
  }

  Future<List<Map<String, dynamic>>> getIncomingInterests() {
    return dioClient.runGuarded((_) async {
      final response = await dioClient.dio.get<Map<String, dynamic>>(
        '/api/v1/matching/incoming-interests',
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty matching/incoming-interests response',
        );
      }
      final rawItems = data['items'];
      if (rawItems is! List) {
        return const <Map<String, dynamic>>[];
      }
      return rawItems
          .whereType<Map<dynamic, dynamic>>()
          .map((Map<dynamic, dynamic> item) => Map<String, dynamic>.from(item))
          .toList(growable: false);
    });
  }

  Future<List<Map<String, dynamic>>> searchProfiles(String query) {
    return dioClient.runGuarded((_) async {
      final response = await dioClient.dio.get<Map<String, dynamic>>(
        '/api/v1/matching/search',
        queryParameters: <String, dynamic>{'q': query},
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty matching/search response',
        );
      }
      final rawItems = data['items'];
      if (rawItems is! List) {
        return const <Map<String, dynamic>>[];
      }
      return rawItems
          .whereType<Map<dynamic, dynamic>>()
          .map((Map<dynamic, dynamic> item) => Map<String, dynamic>.from(item))
          .toList(growable: false);
    });
  }

  Future<void> unmatch(String matchId) {
    return dioClient.runGuarded((_) async {
      await _matchingApi.matchingUnmatch(matchId: matchId);
    });
  }

  /// Returns `null` when `/api/v1/profile/me` responds with HTTP 404.
  Future<MyProfileResponse?> getMyProfile() async {
    try {
      return await dioClient.runGuarded((_) async {
        final response = await _profileApi.profileGetMyProfile();
        return response.data;
      });
    } on ApiFailure catch (failure) {
      if (failure.statusCode == 404 || failure.code == ApiErrorCode.notFound) {
        return null;
      }
      rethrow;
    }
  }

  Future<ProfileReferenceDataResponse> getReferenceData() {
    return dioClient.runGuarded((_) async {
      final response = await _profileApi.profileGetReferenceData();
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty profile/reference-data response',
        );
      }
      return data;
    });
  }
}
