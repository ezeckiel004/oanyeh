import '../entities/blocked_user.dart';
import '../entities/delete_account_input.dart';
import '../entities/report_entities.dart';
import '../entities/user_data_export.dart';

/// Pure domain contract for reporting, blocking, RGPD export, and account deletion.
abstract interface class SafetyRepository {
  Future<List<BlockedUser>> listBlockedUsers();

  Future<BlockedUser> blockUser(String blockedUserId);

  Future<void> unblockUser(String blockedUserId);

  Future<ReportCreated> createReport(CreateReportInput input);

  Future<UserDataExport> exportMyData();

  Future<void> deleteMyAccount(DeleteAccountInput input);
}
