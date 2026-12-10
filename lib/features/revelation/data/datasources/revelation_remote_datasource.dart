import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';

/// Remote datasource calling `/revelation`, `/summary`, and best-effort
/// participant metadata (`/journeys/{id}` & `/profile/me`).
class RevelationRemoteDataSource {
  RevelationRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
  })  : _answersApi = api.getAnswersApi(),
        _summaryApi = api.getSummaryApi(),
        _journeyApi = api.getJourneyApi(),
        _profileApi = api.getProfileApi();

  final DioClient dioClient;
  final AnswersApi _answersApi;
  final SummaryApi _summaryApi;
  final JourneyApi _journeyApi;
  final ProfileApi _profileApi;

  Future<Map<String, dynamic>> getTierRevelationRaw({
    required String journeyId,
    required int tierNumber,
  }) {
    return dioClient.runGuarded((dio) async {
      final response = await dio.get<Map<String, dynamic>>(
        '/api/v1/journeys/$journeyId/tiers/$tierNumber/revelation',
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty tier revelation response',
        );
      }
      return data;
    });
  }

  Future<TierRevelationResponse> getTierRevelation({
    required String journeyId,
    required int tierNumber,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _answersApi.answersGetTierRevelation(
        journeyId: journeyId,
        tierNumber: tierNumber,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty tier revelation response',
        );
      }
      return data;
    });
  }

  Future<TierSummaryResponse> getTierSummary({
    required String journeyId,
    required int tierNumber,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _summaryApi.summaryGetTierSummary(
        journeyId: journeyId,
        tierNumber: tierNumber,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty tier summary response',
        );
      }
      return data;
    });
  }

  Future<JourneyDetailResponse?> getJourneyDetailSafe(String journeyId) async {
    try {
      return await dioClient.runGuarded((_) async {
        final response = await _journeyApi.journeyGetJourneyDetail(
          journeyId: journeyId,
        );
        return response.data;
      });
    } on AppFailure {
      return null;
    }
  }

  Future<MyProfileResponse?> getMyProfileSafe() async {
    try {
      return await dioClient.runGuarded((_) async {
        final response = await _profileApi.profileGetMyProfile();
        return response.data;
      });
    } on AppFailure {
      return null;
    }
  }
}
