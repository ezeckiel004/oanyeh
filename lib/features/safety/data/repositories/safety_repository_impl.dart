import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/storage/secure_token_storage.dart';
import '../../domain/entities/blocked_user.dart';
import '../../domain/entities/delete_account_input.dart';
import '../../domain/entities/report_entities.dart';
import '../../domain/entities/user_data_export.dart';
import '../../domain/repositories/safety_repository.dart';
import '../datasources/safety_remote_datasource.dart';
import '../mappers/safety_mapper.dart';

/// Concrete [SafetyRepository] backed by [SafetyRemoteDataSource] and [TokenStorage].
class SafetyRepositoryImpl implements SafetyRepository {
  SafetyRepositoryImpl({
    required this.remoteDataSource,
    required this.tokenStorage,
  });

  final SafetyRemoteDataSource remoteDataSource;
  final TokenStorage tokenStorage;

  @override
  Future<List<BlockedUser>> listBlockedUsers() async {
    final dto = await remoteDataSource.listBlockedUsers();
    return dto.items
        .map(SafetyMapper.toBlockedUser)
        .toList(growable: false);
  }

  @override
  Future<BlockedUser> blockUser(String blockedUserId) async {
    final dto = await remoteDataSource.blockUser(
      BlockUserRequest(blockedUserId: blockedUserId.trim()),
    );
    return SafetyMapper.toBlockedUser(dto);
  }

  @override
  Future<void> unblockUser(String blockedUserId) {
    return remoteDataSource.unblockUser(blockedUserId.trim());
  }

  @override
  Future<ReportCreated> createReport(CreateReportInput input) async {
    final request = SafetyMapper.toCreateReportRequest(input);
    final dto = await remoteDataSource.createReport(request);
    return SafetyMapper.toReportCreated(dto);
  }

  @override
  Future<UserDataExport> exportMyData() async {
    final dto = await remoteDataSource.exportMyData();
    return SafetyMapper.toUserDataExport(dto);
  }

  @override
  Future<void> deleteMyAccount(DeleteAccountInput input) async {
    final request = SafetyMapper.toDeleteAccountRequest(input);
    await remoteDataSource.deleteMyAccount(request);
    await tokenStorage.clear();
  }
}
