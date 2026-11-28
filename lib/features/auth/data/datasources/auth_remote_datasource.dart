import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';
import '../../domain/entities/age_policy.dart';

/// Remote datasource calling `/api/v1/auth/*` via the generated [AuthApi].
class AuthRemoteDataSource {
  AuthRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
  }) : _authApi = api.getAuthApi();

  final DioClient dioClient;
  final AuthApi _authApi;

  Future<RegisterResponse> register(RegisterRequest request) {
    return dioClient.runGuarded((Dio dio) async {
      final payload = <String, dynamic>{
        ...request.toJson(),
        // Backend B1 requires strict YYYY-MM-DD calendar date instead of ISO timestamp.
        'birthDate': AgePolicy.formatIsoCalendarDate(request.birthDate),
      };
      final response = await dio.request<Object>(
        '/api/v1/auth/register',
        data: jsonEncode(payload),
        options: Options(
          method: 'POST',
          contentType: 'application/json',
          extra: const <String, dynamic>{'secure': <Map<String, String>>[]},
        ),
      );
      final rawData = response.data;
      if (rawData is! Map<Object?, Object?>) {
        throw const AppFailure.unexpected(detail: 'Empty register response');
      }
      return RegisterResponse.fromJson(Map<String, dynamic>.from(rawData));
    });
  }

  Future<AuthTokensResponse> verifyEmailOtp({
    required String email,
    required String code,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _authApi.authVerifyContact(
        verifyContactRequest: VerifyContactRequest(
          email: email,
          channel: VerificationChannel.EMAIL,
          code: code,
        ),
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty verify-contact response',
        );
      }
      return data;
    });
  }

  Future<void> resendEmailVerification({required String email}) {
    return dioClient.runGuarded((_) async {
      await _authApi.authResendVerification(
        resendVerificationRequest: ResendVerificationRequest(
          email: email,
          channel: VerificationChannel.EMAIL,
        ),
      );
    });
  }

  Future<AuthTokensResponse> login(LoginRequest request) {
    return dioClient.runGuarded((_) async {
      final response = await _authApi.authLogin(loginRequest: request);
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(detail: 'Empty login response');
      }
      return data;
    });
  }

  Future<AuthUserView> getMe() {
    return dioClient.runGuarded((_) async {
      final response = await _authApi.authGetMe();
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(detail: 'Empty auth/me response');
      }
      return data;
    });
  }

  Future<void> logout({required String refreshToken}) {
    return dioClient.runGuarded((_) async {
      await _authApi.authLogout(
        refreshTokenRequest: RefreshTokenRequest(refreshToken: refreshToken),
      );
    });
  }

  Future<void> logoutAll() {
    return dioClient.runGuarded((_) async {
      await _authApi.authLogoutAll();
    });
  }
}
