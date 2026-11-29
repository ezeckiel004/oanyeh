import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';

/// Remote datasource calling `/api/v1/journeys/*`, `/answer`, and `/profile/me`.
class JourneyRemoteDataSource {
  JourneyRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
  })  : _journeyApi = api.getJourneyApi(),
        _answersApi = api.getAnswersApi(),
        _profileApi = api.getProfileApi();

  final DioClient dioClient;
  final JourneyApi _journeyApi;
  final AnswersApi _answersApi;
  final ProfileApi _profileApi;

  Future<JourneyListResponse> listMyJourneys({
    int page = 1,
    int limit = 20,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _journeyApi.journeyListMyJourneys(
        page: page,
        limit: limit,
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

  Future<JourneyDetailResponse> getJourneyByMatch(String matchId) {
    return dioClient.runGuarded((_) async {
      final response = await _journeyApi.journeyGetJourneyByMatch(
        matchId: matchId,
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

  Future<JourneyDetailResponse> getJourneyDetail(String journeyId) {
    return dioClient.runGuarded((_) async {
      final response = await _journeyApi.journeyGetJourneyDetail(
        journeyId: journeyId,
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

  Future<TierDetailResponse> getTierDetail({
    required String journeyId,
    required int tierNumber,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _journeyApi.journeyGetTierDetail(
        journeyId: journeyId,
        tierNumber: tierNumber,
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

  Future<SubmitAnswerResponse> submitAnswer({
    required String journeyId,
    required int tierNumber,
    required String journeyQuestionId,
    required SubmitAnswerRequest request,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _answersApi.answersSubmitAnswer(
        journeyId: journeyId,
        tierNumber: tierNumber,
        journeyQuestionId: journeyQuestionId,
        submitAnswerRequest: request,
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
