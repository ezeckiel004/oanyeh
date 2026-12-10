import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';

/// Remote datasource calling `/api/v1/journeys/*`, `/answer`, and `/profile/me`.
class JourneyRemoteDataSource {
  JourneyRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
  }) : _profileApi = api.getProfileApi();

  final DioClient dioClient;
  final ProfileApi _profileApi;

  Future<Map<String, dynamic>> listMyJourneysRaw({
    int page = 1,
    int limit = 20,
  }) {
    return dioClient.runGuarded((dio) async {
      final response = await dio.get<Map<String, dynamic>>(
        '/api/v1/journeys',
        queryParameters: <String, Object?>{'page': page, 'limit': limit},
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty journeys list response',
        );
      }
      return data;
    });
  }

  Future<Map<String, dynamic>> getJourneyByMatchRaw(String matchId) {
    return dioClient.runGuarded((dio) async {
      final response = await dio.get<Map<String, dynamic>>(
        '/api/v1/journeys/by-match/$matchId',
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty journey by-match response',
        );
      }
      return data;
    });
  }

  Future<Map<String, dynamic>> getJourneyDetailRaw(String journeyId) {
    return dioClient.runGuarded((dio) async {
      final response = await dio.get<Map<String, dynamic>>(
        '/api/v1/journeys/$journeyId',
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty journey detail response',
        );
      }
      return data;
    });
  }

  Future<Map<String, dynamic>> getTierDetailRaw({
    required String journeyId,
    required int tierNumber,
  }) {
    return dioClient.runGuarded((dio) async {
      final response = await dio.get<Map<String, dynamic>>(
        '/api/v1/journeys/$journeyId/tiers/$tierNumber',
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty tier detail response',
        );
      }
      return data;
    });
  }

  Future<Map<String, dynamic>> submitAnswerRaw({
    required String journeyId,
    required int tierNumber,
    required String journeyQuestionId,
    required Map<String, Object?> payload,
  }) {
    return dioClient.runGuarded((dio) async {
      final response = await dio.post<Map<String, dynamic>>(
        '/api/v1/journeys/$journeyId/tiers/$tierNumber/questions/$journeyQuestionId/answer',
        data: payload,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty submit answer response',
        );
      }
      return data;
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
}
