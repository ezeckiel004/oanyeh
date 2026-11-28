import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../app/router/app_router.dart';
import '../../../../core/error/app_failure.dart';
import '../../data/safety_data_providers.dart';
import '../../domain/entities/blocked_user.dart';
import '../../domain/entities/delete_account_input.dart';
import '../../domain/entities/report_entities.dart';
import '../../domain/entities/user_data_export.dart';
import '../../domain/repositories/safety_repository.dart';

enum SafetyLoadStatus { initial, loading, ready, error }

enum SafetyFeedback {
  blocked,
  unblocked,
  reportCreated,
  dataExported,
  accountDeleted,
}

/// Presentation state for blocking, safety reporting, RGPD export, and account deletion.
class SafetyState {
  const SafetyState({
    this.blockedUsersStatus = SafetyLoadStatus.initial,
    this.blockedUsers = const <BlockedUser>[],
    this.unblockingUserIds = const <String>{},
    this.isBlockingUser = false,
    this.blockedUsersFailure,
    this.isSubmittingReport = false,
    this.lastCreatedReport,
    this.reportFailure,
    this.isExportingData = false,
    this.exportedData,
    this.exportFailure,
    this.isDeletingAccount = false,
    this.accountDeleted = false,
    this.deleteFailure,
    this.feedback,
  });

  final SafetyLoadStatus blockedUsersStatus;
  final List<BlockedUser> blockedUsers;
  final Set<String> unblockingUserIds;
  final bool isBlockingUser;
  final AppFailure? blockedUsersFailure;

  final bool isSubmittingReport;
  final ReportCreated? lastCreatedReport;
  final AppFailure? reportFailure;

  final bool isExportingData;
  final UserDataExport? exportedData;
  final AppFailure? exportFailure;

  final bool isDeletingAccount;
  final bool accountDeleted;
  final AppFailure? deleteFailure;

  final SafetyFeedback? feedback;

  bool get isLoadingBlockedUsers =>
      blockedUsersStatus == SafetyLoadStatus.loading;

  SafetyState copyWith({
    SafetyLoadStatus? blockedUsersStatus,
    List<BlockedUser>? blockedUsers,
    Set<String>? unblockingUserIds,
    bool? isBlockingUser,
    AppFailure? blockedUsersFailure,
    bool clearBlockedUsersFailure = false,
    bool? isSubmittingReport,
    ReportCreated? lastCreatedReport,
    bool clearLastCreatedReport = false,
    AppFailure? reportFailure,
    bool clearReportFailure = false,
    bool? isExportingData,
    UserDataExport? exportedData,
    bool clearExportedData = false,
    AppFailure? exportFailure,
    bool clearExportFailure = false,
    bool? isDeletingAccount,
    bool? accountDeleted,
    AppFailure? deleteFailure,
    bool clearDeleteFailure = false,
    SafetyFeedback? feedback,
    bool clearFeedback = false,
  }) {
    return SafetyState(
      blockedUsersStatus: blockedUsersStatus ?? this.blockedUsersStatus,
      blockedUsers: blockedUsers ?? this.blockedUsers,
      unblockingUserIds: unblockingUserIds ?? this.unblockingUserIds,
      isBlockingUser: isBlockingUser ?? this.isBlockingUser,
      blockedUsersFailure: clearBlockedUsersFailure
          ? null
          : (blockedUsersFailure ?? this.blockedUsersFailure),
      isSubmittingReport: isSubmittingReport ?? this.isSubmittingReport,
      lastCreatedReport: clearLastCreatedReport
          ? null
          : (lastCreatedReport ?? this.lastCreatedReport),
      reportFailure:
          clearReportFailure ? null : (reportFailure ?? this.reportFailure),
      isExportingData: isExportingData ?? this.isExportingData,
      exportedData:
          clearExportedData ? null : (exportedData ?? this.exportedData),
      exportFailure:
          clearExportFailure ? null : (exportFailure ?? this.exportFailure),
      isDeletingAccount: isDeletingAccount ?? this.isDeletingAccount,
      accountDeleted: accountDeleted ?? this.accountDeleted,
      deleteFailure:
          clearDeleteFailure ? null : (deleteFailure ?? this.deleteFailure),
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
    );
  }
}

/// Coordinates safety reports, user blocks, RGPD JSON export, and account deletion (F7).
class SafetyNotifier extends Notifier<SafetyState> {
  SafetyRepository get _repository => ref.read(safetyRepositoryProvider);

  @override
  SafetyState build() => const SafetyState();

  /// Resets all transient error banners, feedback flags, and post-delete state.
  void clearFeedback() {
    state = state.copyWith(
      clearBlockedUsersFailure: true,
      clearReportFailure: true,
      clearExportFailure: true,
      clearDeleteFailure: true,
      clearLastCreatedReport: true,
      clearFeedback: true,
      accountDeleted: false,
    );
  }

  Future<void> loadBlockedUsers() async {
    state = state.copyWith(
      blockedUsersStatus: SafetyLoadStatus.loading,
      clearBlockedUsersFailure: true,
      clearFeedback: true,
    );

    try {
      final items = await _repository.listBlockedUsers();
      state = state.copyWith(
        blockedUsersStatus: SafetyLoadStatus.ready,
        blockedUsers: List<BlockedUser>.unmodifiable(items),
        clearBlockedUsersFailure: true,
      );
    } on AppFailure catch (failure) {
      state = state.copyWith(
        blockedUsersStatus: SafetyLoadStatus.error,
        blockedUsersFailure: failure,
      );
    }
  }

  Future<bool> blockUser(String blockedUserId) async {
    state = state.copyWith(
      isBlockingUser: true,
      clearBlockedUsersFailure: true,
      clearFeedback: true,
    );

    try {
      final item = await _repository.blockUser(blockedUserId);
      final updated = <BlockedUser>[
        item,
        for (final existing in state.blockedUsers)
          if (existing.blockedUserId != item.blockedUserId) existing,
      ];
      state = state.copyWith(
        blockedUsersStatus: SafetyLoadStatus.ready,
        blockedUsers: List<BlockedUser>.unmodifiable(updated),
        isBlockingUser: false,
        feedback: SafetyFeedback.blocked,
        clearBlockedUsersFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isBlockingUser: false,
        blockedUsersFailure: failure,
      );
      return false;
    }
  }

  Future<bool> unblockUser(String blockedUserId) async {
    state = state.copyWith(
      unblockingUserIds: <String>{...state.unblockingUserIds, blockedUserId},
      clearBlockedUsersFailure: true,
      clearFeedback: true,
    );

    try {
      await _repository.unblockUser(blockedUserId);
      final remaining = state.blockedUsers
          .where((BlockedUser user) => user.blockedUserId != blockedUserId)
          .toList(growable: false);
      final nextInFlight = Set<String>.from(state.unblockingUserIds)
        ..remove(blockedUserId);

      state = state.copyWith(
        blockedUsersStatus: SafetyLoadStatus.ready,
        blockedUsers: List<BlockedUser>.unmodifiable(remaining),
        unblockingUserIds: Set<String>.unmodifiable(nextInFlight),
        feedback: SafetyFeedback.unblocked,
        clearBlockedUsersFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      final nextInFlight = Set<String>.from(state.unblockingUserIds)
        ..remove(blockedUserId);
      state = state.copyWith(
        unblockingUserIds: Set<String>.unmodifiable(nextInFlight),
        blockedUsersFailure: failure,
      );
      return false;
    }
  }

  Future<bool> submitReport(CreateReportInput input) async {
    state = state.copyWith(
      isSubmittingReport: true,
      clearReportFailure: true,
      clearFeedback: true,
      clearLastCreatedReport: true,
    );

    try {
      final created = await _repository.createReport(input);
      state = state.copyWith(
        isSubmittingReport: false,
        lastCreatedReport: created,
        feedback: SafetyFeedback.reportCreated,
        clearReportFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isSubmittingReport: false,
        reportFailure: failure,
      );
      return false;
    }
  }

  Future<bool> exportMyData() async {
    state = state.copyWith(
      isExportingData: true,
      clearExportFailure: true,
      clearFeedback: true,
    );

    try {
      final archive = await _repository.exportMyData();
      state = state.copyWith(
        isExportingData: false,
        exportedData: archive,
        feedback: SafetyFeedback.dataExported,
        clearExportFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isExportingData: false,
        exportFailure: failure,
      );
      return false;
    }
  }

  Future<bool> deleteAccount(DeleteAccountInput input) async {
    state = state.copyWith(
      isDeletingAccount: true,
      accountDeleted: false,
      clearDeleteFailure: true,
      clearFeedback: true,
    );

    try {
      await _repository.deleteMyAccount(input);
      state = state.copyWith(
        isDeletingAccount: false,
        accountDeleted: true,
        feedback: SafetyFeedback.accountDeleted,
        clearDeleteFailure: true,
        clearExportedData: true,
        blockedUsers: const <BlockedUser>[],
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(false);
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isDeletingAccount: false,
        accountDeleted: false,
        deleteFailure: failure,
      );
      return false;
    }
  }
}

final safetyNotifierProvider = NotifierProvider<SafetyNotifier, SafetyState>(
  SafetyNotifier.new,
);
