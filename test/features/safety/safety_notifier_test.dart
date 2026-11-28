import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/app/router/app_router.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/safety/data/safety_data_providers.dart';
import 'package:oanyeh/features/safety/domain/entities/blocked_user.dart';
import 'package:oanyeh/features/safety/domain/entities/delete_account_input.dart';
import 'package:oanyeh/features/safety/domain/entities/report_entities.dart';
import 'package:oanyeh/features/safety/domain/entities/safety_enums.dart';
import 'package:oanyeh/features/safety/domain/entities/user_data_export.dart';
import 'package:oanyeh/features/safety/domain/repositories/safety_repository.dart';
import 'package:oanyeh/features/safety/presentation/providers/safety_notifier.dart';

class FakeSafetyRepository implements SafetyRepository {
  List<BlockedUser> blockedUsersResult = <BlockedUser>[
    BlockedUser(
      blockedUserId: '22222222-2222-4222-8222-222222222222',
      displayName: 'David',
      createdAt: DateTime.utc(2026, 11, 20, 10),
    ),
  ];

  UserDataExport exportResult = UserDataExport(
    exportedAt: DateTime.utc(2026, 11, 28, 14),
    account: ExportedAccount(
      id: '11111111-1111-4111-8111-111111111111',
      email: 'sarah@exemple.fr',
      role: 'USER',
      status: 'ACTIVE',
      emailVerified: true,
      phoneVerified: false,
      hasCompletedProfile: true,
      createdAt: DateTime.utc(2026, 11, 1, 9),
    ),
    profile: ExportedProfile(
      userId: '11111111-1111-4111-8111-111111111111',
      displayName: 'Sarah',
      city: 'Lyon',
      countryCode: 'FR',
      hasCoordinates: false,
      age: 29,
      gender: 'WOMAN',
      seekingGenders: const <String>['MAN'],
      relationshipMode: 'DATING',
      faithPreference: 'WITHOUT_FAITH',
      intentions: const <String>['serious_relationship'],
      values: const <String>['honesty'],
      ageRangeMin: 24,
      ageRangeMax: 35,
      isDiscoverable: true,
      updatedAt: DateTime.utc(2026, 11, 15, 10),
    ),
    consents: <ExportedConsent>[
      ExportedConsent(
        consentType: 'PRIVACY_POLICY',
        policyVersion: '2026-11',
        granted: true,
        grantedAt: DateTime.utc(2026, 11, 1, 9),
      ),
    ],
    ownAnswers: <ExportedOwnAnswer>[
      ExportedOwnAnswer(
        journeyId: '44444444-4444-4444-8444-444444444444',
        tierNumber: 1,
        promptText: 'Quelles valeurs vous guident ?',
        selectedOptionLabel: 'Bienveillance',
        submittedAt: DateTime.utc(2026, 11, 22, 18),
      ),
    ],
    ownMessages: <ExportedOwnMessage>[
      ExportedOwnMessage(
        conversationId: '55555555-5555-4555-8555-555555555555',
        body: 'Bonjour !',
        createdAt: DateTime.utc(2026, 11, 23, 12),
      ),
    ],
  );

  AppFailure? nextError;
  AppFailure? nextReportError;
  AppFailure? nextExportError;
  AppFailure? nextDeleteError;

  int listBlockedCalls = 0;
  int blockUserCalls = 0;
  int unblockUserCalls = 0;
  int createReportCalls = 0;
  int exportMyDataCalls = 0;
  int deleteAccountCalls = 0;

  String? lastUnblockedUserId;
  CreateReportInput? lastReportInput;
  DeleteAccountInput? lastDeleteInput;
  bool localTokensCleared = false;

  @override
  Future<List<BlockedUser>> listBlockedUsers() async {
    listBlockedCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    return blockedUsersResult;
  }

  @override
  Future<BlockedUser> blockUser(String blockedUserId) async {
    blockUserCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    final added = BlockedUser(
      blockedUserId: blockedUserId,
      displayName: 'Utilisateur bloqué',
      createdAt: DateTime.utc(2026, 11, 28, 12),
    );
    blockedUsersResult = <BlockedUser>[added, ...blockedUsersResult];
    return added;
  }

  @override
  Future<void> unblockUser(String blockedUserId) async {
    unblockUserCalls++;
    lastUnblockedUserId = blockedUserId;
    if (nextError != null) {
      throw nextError!;
    }
    blockedUsersResult = blockedUsersResult
        .where((BlockedUser u) => u.blockedUserId != blockedUserId)
        .toList(growable: false);
  }

  @override
  Future<ReportCreated> createReport(CreateReportInput input) async {
    createReportCalls++;
    lastReportInput = input;
    if (nextReportError != null) {
      throw nextReportError!;
    }
    if (nextError != null) {
      throw nextError!;
    }
    return ReportCreated(
      reportId: '99999999-9999-4999-8999-999999999999',
      status: ReportStatusValue.open,
      blocked: input.alsoBlock,
      createdAt: DateTime.utc(2026, 11, 28, 15),
    );
  }

  @override
  Future<UserDataExport> exportMyData() async {
    exportMyDataCalls++;
    if (nextExportError != null) {
      throw nextExportError!;
    }
    if (nextError != null) {
      throw nextError!;
    }
    return exportResult;
  }

  @override
  Future<void> deleteMyAccount(DeleteAccountInput input) async {
    deleteAccountCalls++;
    lastDeleteInput = input;
    if (nextDeleteError != null) {
      throw nextDeleteError!;
    }
    if (nextError != null) {
      throw nextError!;
    }
    localTokensCleared = true;
  }
}

void main() {
  group('SafetyNotifier', () {
    late FakeSafetyRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeSafetyRepository();
      container = ProviderContainer(
        overrides: <Override>[
          safetyRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      container.read(authSessionProvider.notifier).setAuthenticated(true);
    });

    tearDown(() {
      container.dispose();
    });

    test('loadBlockedUsers, blockUser, and unblockUser update state and handle errors', () async {
      final notifier = container.read(safetyNotifierProvider.notifier);

      await notifier.loadBlockedUsers();
      var state = container.read(safetyNotifierProvider);
      expect(state.blockedUsersStatus, SafetyLoadStatus.ready);
      expect(state.blockedUsers.length, 1);

      final blockedOk = await notifier.blockUser(
        '33333333-3333-4333-8333-333333333333',
      );
      expect(blockedOk, isTrue);
      state = container.read(safetyNotifierProvider);
      expect(state.blockedUsers.length, 2);
      expect(state.feedback, SafetyFeedback.blocked);

      final unblockedOk = await notifier.unblockUser(
        '22222222-2222-4222-8222-222222222222',
      );
      expect(unblockedOk, isTrue);
      state = container.read(safetyNotifierProvider);
      expect(state.blockedUsers.length, 1);
      expect(state.unblockingUserIds, isEmpty);
      expect(state.feedback, SafetyFeedback.unblocked);

      fakeRepo.nextError = const AppFailure.network(detail: 'offline');
      expect(
        await notifier.blockUser('44444444-4444-4444-8444-444444444444'),
        isFalse,
      );
      expect(
        container.read(safetyNotifierProvider).blockedUsersFailure,
        const AppFailure.network(detail: 'offline'),
      );

      expect(
        await notifier.unblockUser('33333333-3333-4333-8333-333333333333'),
        isFalse,
      );
      expect(
        container.read(safetyNotifierProvider).unblockingUserIds,
        isEmpty,
      );

      await notifier.loadBlockedUsers();
      expect(
        container.read(safetyNotifierProvider).blockedUsersStatus,
        SafetyLoadStatus.error,
      );
    });

    test('submitReport stores created report and maps failures', () async {
      final notifier = container.read(safetyNotifierProvider.notifier);

      const input = CreateReportInput(
        reportedUserId: '22222222-2222-4222-8222-222222222222',
        contextType: ReportContextTypeOption.profile,
        reason: ReportReasonOption.harassment,
        details: 'Comportement inapproprié',
        alsoBlock: true,
      );

      final ok = await notifier.submitReport(input);
      expect(ok, isTrue);
      var state = container.read(safetyNotifierProvider);
      expect(state.feedback, SafetyFeedback.reportCreated);
      expect(state.lastCreatedReport?.blocked, isTrue);

      notifier.clearFeedback();
      expect(container.read(safetyNotifierProvider).feedback, isNull);

      fakeRepo.nextReportError = const AppFailure.api(
        code: ApiErrorCode.tierNotRevealed,
        rawCode: 'TIER_NOT_REVEALED',
        statusCode: 403,
      );
      final failed = await notifier.submitReport(input);
      expect(failed, isFalse);
      state = container.read(safetyNotifierProvider);
      expect(state.isSubmittingReport, isFalse);
      expect(
        state.reportFailure,
        isA<ApiFailure>().having(
          (ApiFailure f) => f.code,
          'code',
          ApiErrorCode.tierNotRevealed,
        ),
      );
      expect(state.exportFailure, isNull);
    });

    test('exportMyData stores archive and handles rate limit error', () async {
      final notifier = container.read(safetyNotifierProvider.notifier);

      final ok = await notifier.exportMyData();
      expect(ok, isTrue);
      var state = container.read(safetyNotifierProvider);
      expect(state.exportedData?.account.email, 'sarah@exemple.fr');
      expect(state.feedback, SafetyFeedback.dataExported);

      fakeRepo.nextExportError = const AppFailure.api(
        code: ApiErrorCode.rateLimitExceeded,
        rawCode: 'RATE_LIMIT_EXCEEDED',
        statusCode: 429,
      );
      final failed = await notifier.exportMyData();
      expect(failed, isFalse);
      state = container.read(safetyNotifierProvider);
      expect(state.isExportingData, isFalse);
      expect(state.exportFailure, isNotNull);
    });

    test('deleteAccount purges local session and resets authSessionProvider only on success', () async {
      final notifier = container.read(safetyNotifierProvider.notifier);
      await notifier.loadBlockedUsers();
      await notifier.exportMyData();

      fakeRepo.nextDeleteError = const AppFailure.api(
        code: ApiErrorCode.unauthorized,
        rawCode: 'UNAUTHORIZED',
        statusCode: 401,
      );
      final failed = await notifier.deleteAccount(
        const DeleteAccountInput(
          currentPassword: 'wrong',
          confirmationText: 'SUPPRIMER',
        ),
      );
      expect(failed, isFalse);
      expect(container.read(authSessionProvider), isTrue);
      expect(container.read(safetyNotifierProvider).accountDeleted, isFalse);
      expect(container.read(safetyNotifierProvider).deleteFailure, isNotNull);

      fakeRepo.nextDeleteError = null;
      final ok = await notifier.deleteAccount(
        const DeleteAccountInput(
          currentPassword: 'good-password',
          confirmationText: 'SUPPRIMER',
        ),
      );
      expect(ok, isTrue);
      final state = container.read(safetyNotifierProvider);
      expect(state.accountDeleted, isTrue);
      expect(state.feedback, SafetyFeedback.accountDeleted);
      expect(state.exportedData, isNull);
      expect(state.blockedUsers, isEmpty);
      expect(fakeRepo.localTokensCleared, isTrue);
      expect(container.read(authSessionProvider), isFalse);

      notifier.clearFeedback();
      expect(container.read(safetyNotifierProvider).accountDeleted, isFalse);
      expect(container.read(safetyNotifierProvider).feedback, isNull);
    });
  });
}
