import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';

/// Remote datasource calling `/api/v1/profile/*` via the generated [ProfileApi].
class ProfileRemoteDataSource {
  ProfileRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
  }) : _profileApi = api.getProfileApi();

  final DioClient dioClient;
  final ProfileApi _profileApi;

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

  /// Returns `null` when the server responds with HTTP 404 (profile not created yet).
  Future<MyProfileResponse?> getMyProfile() async {
    try {
      return await dioClient.runGuarded((_) async {
        final response = await _profileApi.profileGetMyProfile();
        final data = response.data;
        if (data == null) {
          throw const AppFailure.unexpected(detail: 'Empty profile/me response');
        }
        return data;
      });
    } on ApiFailure catch (failure) {
      if (failure.statusCode == 404 || failure.code == ApiErrorCode.notFound) {
        return null;
      }
      rethrow;
    }
  }

  Future<MyProfileResponse> upsertMyProfile(UpsertProfileRequest request) {
    return dioClient.runGuarded((_) async {
      final response = await _profileApi.profileUpsertMyProfile(
        upsertProfileRequest: request,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty upsert profile/me response',
        );
      }
      return data;
    });
  }

  Future<ConsentListResponse> listConsents() {
    return dioClient.runGuarded((_) async {
      final response = await _profileApi.profileListConsents();
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty profile/consents response',
        );
      }
      return data;
    });
  }

  Future<UserConsentView> recordConsent(RecordConsentRequest request) {
    return dioClient.runGuarded((_) async {
      final response = await _profileApi.profileRecordConsent(
        recordConsentRequest: request,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty record profile/consents response',
        );
      }
      return data;
    });
  }

  Future<String> uploadAvatar(Uint8List bytes, String filename) {
    return dioClient.runGuarded((_) async {
      final formData = FormData.fromMap(<String, dynamic>{
        'file': MultipartFile.fromBytes(bytes, filename: filename),
      });
      final response = await dioClient.dio.post<Map<String, dynamic>>(
        '/api/v1/profile/avatar',
        data: formData,
      );
      final avatarUrl = response.data?['avatarUrl'] as String?;
      if (avatarUrl == null || avatarUrl.isEmpty) {
        throw const AppFailure.unexpected(
          detail: 'Empty upload profile/avatar response',
        );
      }
      return avatarUrl;
    });
  }

  Future<void> deleteAvatar() {
    return dioClient.runGuarded((_) async {
      await dioClient.dio.delete<void>('/api/v1/profile/avatar');
    });
  }
}
