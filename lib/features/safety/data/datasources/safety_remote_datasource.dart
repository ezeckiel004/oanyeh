import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';

/// Remote datasource calling `/api/v1/safety/*` and `/api/v1/blocks/*`
/// via generated [SafetyApi] and [BlocksApi].
class SafetyRemoteDataSource {
  SafetyRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
  })  : _safetyApi = api.getSafetyApi(),
        _blocksApi = api.getBlocksApi();

  final DioClient dioClient;
  final SafetyApi _safetyApi;
  final BlocksApi _blocksApi;

  Future<BlockListResponse> listBlockedUsers() {
    return dioClient.runGuarded((_) async {
      final response = await _blocksApi.blocksListBlockedUsers();
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(detail: 'Empty blocks list response');
      }
      return data;
    });
  }

  Future<BlockItemView> blockUser(BlockUserRequest request) {
    return dioClient.runGuarded((_) async {
      final response = await _blocksApi.blocksBlockUser(
        blockUserRequest: request,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(detail: 'Empty block user response');
      }
      return data;
    });
  }

  Future<void> unblockUser(String blockedUserId) {
    return dioClient.runGuarded((_) async {
      await _blocksApi.blocksUnblockUser(blockedUserId: blockedUserId);
    });
  }

  Future<ReportCreatedResponse> createReport(CreateReportRequest request) {
    return dioClient.runGuarded((_) async {
      final response = await _safetyApi.safetyCreateReport(
        createReportRequest: request,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty create report response',
        );
      }
      return data;
    });
  }

  Future<UserDataExportResponse> exportMyData() {
    return dioClient.runGuarded((_) async {
      final response = await _safetyApi.safetyExportMyData();
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty safety/account/export response',
        );
      }
      return data;
    });
  }

  Future<void> deleteMyAccount(DeleteAccountRequest request) {
    return dioClient.runGuarded((_) async {
      await _safetyApi.safetyDeleteMyAccount(
        deleteAccountRequest: request,
      );
    });
  }
}
