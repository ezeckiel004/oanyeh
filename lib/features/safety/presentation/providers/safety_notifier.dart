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
    this.isSubmittingReport = false,
    this.lastCreatedReport,
    this.isExportingData = false,
    this.exportedData,
    this.isDeletingAccount = false,
    this.accountDeleted = false,
    this.feedback,
    this.failure,
  });

  final SafetyLoadStatus blockedUsersStatus;
  final List<BlockedUser> blockedUsers;
  final Set<String> unblockingUserIds;
  final bool isBlockingUser;
  final bool isSubmittingReport;
  final ReportCreated? lastCreatedReport;
  final bool isExportingData;
  final UserDataExport? exportedData;
  final bool isDeletingAccount;
  final bool accountDeleted;
  final SafetyFeedback? feedback;
  final AppFailure? failure;

  bool get isLoadingBlockedUsers =>
      blockedUsersStatus == SafetyLoadStatus.loading;

  SafetyState copyWith({
    SafetyLoadStatus? blockedUsersStatus,
    List<BlockedUser>? blockedUsers,
    Set<String>? unblockingUserIds,
    bool? isBlockingUser,
    bool? isSubmittingReport,
    ReportCreated? lastCreatedReport,
    bool clearLastCreatedReport = false,
    bool? isExportingData,
    UserDataExport? exportedData,
    bool clearExportedData = false,
    bool? isDeletingAccount,
    bool? accountDeleted,
    SafetyFeedback? feedback,
    bool clearFeedback = false,
    AppFailure? failure,
    bool clearFailure = false,
  }) {
    return SafetyState(
      blockedUsersStatus: blockedUsersStatus ?? this.blockedUsersStatus,
      blockedUsers: blockedUsers ?? this.blockedUsers,
      unblockingUserIds: unblockingUserIds ?? this.unblockingUserIds,
      isBlockingUser: isBlockingUser ?? this.isBlockingUser,
      isSubmittingReport: isSubmittingReport ?? this.isSubmittingReport,
      lastCreatedReport: clearLastCreatedReport
          ? null
          : (lastCreatedReport ?? this.lastCreatedReport),
      isExportingData: isExportingData ?? this.isExportingData,
      exportedData:
          clearExportedData ? null : (exportedData ?? this.exportedData),
      isDeletingAccount: isDeletingAccount ?? this.isDeletingAccount,
      accountDeleted: accountDeleted ?? this.accountDeleted,
      feedback: clearFeedback ? null : (feedback ?? this.feedback),
      failure: clearFailure ? null : (failure ?? this.failure),
    );
  }
}

/// Coordinates safety reports, user blocks, RGPD JSON export, and account deletion (F7).
class SafetyNotifier extends Notifier<SafetyState> {
  SafetyRepository get _repository => ref.read(safetyRepositoryProvider);

  @override
  SafetyState build() => const SafetyState();

  void clearFeedback() {
    state = state.copyWith(
      clearFailure: true,
      clearFeedback: true,
    );
  }

  Future<void> loadBlockedUsers() async {
    state = state.copyWith(
      blockedUsersStatus: SafetyLoadStatus.loading,
      clearFailure: true,
      clearFeedback: true,
    );

    try {
      final items = await _repository.listBlockedUsers();
      state = state.copyWith(
        blockedUsersStatus: SafetyLoadStatus.ready,
        blockedUsers: List<BlockedUser>.unmodifiable(items),
        clearFailure: true,
      );
    } on AppFailure catch (failure) {
      state = state.copyWith(
        blockedUsersStatus: SafetyLoadStatus.error,
        failure: failure,
      );
    }
  }

  Future<bool> blockUser(String blockedUserId) async {
    state = state.copyWith(
      isBlockingUser: true,
      clearFailure: true,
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
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isBlockingUser: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> unblockUser(String blockedUserId) async {
    state = state.copyWith(
      unblockingUserIds: <String>{...state.unblockingUserIds, blockedUserId},
      clearFailure: true,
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
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      final nextInFlight = Set<String>.from(state.unblockingUserIds)
        ..remove(blockedUserId);
      state = state.copyWith(
        unblockingUserIds: Set<String>.unmodifiable(nextInFlight),
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> submitReport(CreateReportInput input) async {
    state = state.copyWith(
      isSubmittingReport: true,
      clearFailure: true,
      clearFeedback: true,
      clearLastCreatedReport: true,
    );

    try {
      final created = await _repository.createReport(input);
      state = state.copyWith(
        isSubmittingReport: false,
        lastCreatedReport: created,
        feedback: SafetyFeedback.reportCreated,
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isSubmittingReport: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> exportMyData() async {
    state = state.copyWith(
      isExportingData: true,
      clearFailure: true,
      clearFeedback: true,
    );

    try {
      final archive = await _repository.exportMyData();
      state = state.copyWith(
        isExportingData: false,
        exportedData: archive,
        feedback: SafetyFeedback.dataExported,
        clearFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isExportingData: false,
        failure: failure,
      );
      return false;
    }
  }

  Future<bool> deleteAccount(DeleteAccountInput input) async {
    state = state.copyWith(
      isDeletingAccount: true,
      accountDeleted: false,
      clearFailure: true,
      clearFeedback: true,
    );

    try {
      await _repository.deleteMyAccount(input);
      state = state.copyWith(
        isDeletingAccount: false,
        accountDeleted: true,
        feedback: SafetyFeedback.accountDeleted,
        clearFailure: true,
        clearExportedData: true,
        blockedUsers: const <BlockedUser>[],
      );
      ref.read(authSessionProvider.notifier).setAuthenticated(false);
      return true;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        isDeletingAccount: false,
        accountDeleted: false,
        failure: failure,
      );
      return false;
    }
  }
}

final safetyNotifierProvider = NotifierProvider<SafetyNotifier, SafetyState>(
  SafetyNotifier.new,
);
