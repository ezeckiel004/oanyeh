import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/features/safety/domain/entities/blocked_user.dart';
import 'package:oanyeh/features/safety/domain/entities/delete_account_input.dart';
import 'package:oanyeh/features/safety/domain/entities/report_entities.dart';
import 'package:oanyeh/features/safety/domain/entities/safety_enums.dart';
import 'package:oanyeh/features/safety/domain/entities/safety_policy.dart';
import 'package:oanyeh/features/safety/domain/entities/user_data_export.dart';

void main() {
  group('SafetyPolicy', () {
    const validUuid = '11111111-1111-4111-8111-111111111111';

    test('validates UUIDs, reportedUserId, and optional contextId', () {
      expect(SafetyPolicy.isValidUuid(validUuid), isTrue);
      expect(SafetyPolicy.isValidUuid('  $validUuid  '), isTrue);
      expect(SafetyPolicy.isValidUuid('not-a-uuid'), isFalse);

      expect(
        SafetyPolicy.validateReportedUserId(''),
        SafetyValidationIssue.reportedUserIdRequired,
      );
      expect(
        SafetyPolicy.validateReportedUserId('invalid'),
        SafetyValidationIssue.reportedUserIdInvalid,
      );
      expect(SafetyPolicy.validateReportedUserId(validUuid), isNull);

      expect(SafetyPolicy.validateContextId(null), isNull);
      expect(SafetyPolicy.validateContextId('   '), isNull);
      expect(
        SafetyPolicy.validateContextId('bad-id'),
        SafetyValidationIssue.contextIdInvalid,
      );
      expect(SafetyPolicy.validateContextId(validUuid), isNull);
    });

    test('validates contextType, reason, and report details length', () {
      expect(
        SafetyPolicy.validateContextType(ReportContextTypeOption.unknown),
        SafetyValidationIssue.contextTypeUnsupported,
      );
      expect(
        SafetyPolicy.validateContextType(ReportContextTypeOption.profile),
        isNull,
      );

      expect(
        SafetyPolicy.validateReason(ReportReasonOption.unknown),
        SafetyValidationIssue.reportReasonUnsupported,
      );
      expect(
        SafetyPolicy.validateReason(ReportReasonOption.harassment),
        isNull,
      );

      expect(SafetyPolicy.validateReportDetails(null), isNull);
      expect(SafetyPolicy.validateReportDetails('a' * 1000), isNull);
      expect(
        SafetyPolicy.validateReportDetails('a' * 1001),
        SafetyValidationIssue.reportDetailsTooLong,
      );
    });

    test('validates account deletion password and exact SUPPRIMER keyword', () {
      expect(
        SafetyPolicy.validateDeletePassword(''),
        SafetyValidationIssue.deletePasswordRequired,
      );
      expect(SafetyPolicy.validateDeletePassword('secret'), isNull);

      expect(
        SafetyPolicy.validateDeleteConfirmation(''),
        SafetyValidationIssue.deleteConfirmationMismatch,
      );
      expect(
        SafetyPolicy.validateDeleteConfirmation('supprimer'),
        SafetyValidationIssue.deleteConfirmationMismatch,
      );
      expect(
        SafetyPolicy.validateDeleteConfirmation('  SUPPRIMER  '),
        isNull,
      );
    });
  });

  group('Safety domain entities & R1/R4 export serialization', () {
    test('ReportContextTypeOption.fromWireName handles known and unknown values', () {
      expect(
        ReportContextTypeOption.fromWireName('profile'),
        ReportContextTypeOption.profile,
      );
      expect(
        ReportContextTypeOption.fromWireName('CHAT_MESSAGE'),
        ReportContextTypeOption.chatMessage,
      );
      expect(
        ReportContextTypeOption.fromWireName('JOURNEY_ANSWER'),
        ReportContextTypeOption.journeyAnswer,
      );
      expect(
        ReportContextTypeOption.fromWireName(null),
        ReportContextTypeOption.unknown,
      );
      expect(
        ReportContextTypeOption.fromWireName('OTHER'),
        ReportContextTypeOption.unknown,
      );
    });

    test('value equality and hashCode work across domain entities', () {
      final now = DateTime.utc(2026, 11, 28, 12);
      final blockA = BlockedUser(
        blockedUserId: 'u1',
        displayName: 'Alex',
        createdAt: now,
      );
      final blockB = BlockedUser(
        blockedUserId: 'u1',
        displayName: 'Alex',
        createdAt: now,
      );
      expect(blockA, blockB);
      expect(blockA.hashCode, blockB.hashCode);

      const reportInputA = CreateReportInput(
        reportedUserId: 'u1',
        contextType: ReportContextTypeOption.profile,
        reason: ReportReasonOption.harassment,
        details: 'Détail',
        alsoBlock: true,
      );
      const reportInputB = CreateReportInput(
        reportedUserId: 'u1',
        contextType: ReportContextTypeOption.profile,
        reason: ReportReasonOption.harassment,
        details: 'Détail',
        alsoBlock: true,
      );
      expect(reportInputA, reportInputB);
      expect(reportInputA.hashCode, reportInputB.hashCode);

      final createdA = ReportCreated(
        reportId: 'r1',
        status: ReportStatusValue.open,
        blocked: true,
        createdAt: now,
      );
      final createdB = ReportCreated(
        reportId: 'r1',
        status: ReportStatusValue.open,
        blocked: true,
        createdAt: now,
      );
      expect(createdA, createdB);
      expect(createdA.hashCode, createdB.hashCode);

      const deleteA = DeleteAccountInput(
        currentPassword: 'pw',
        confirmationText: 'SUPPRIMER',
      );
      const deleteB = DeleteAccountInput(
        currentPassword: 'pw',
        confirmationText: 'SUPPRIMER',
      );
      expect(deleteA, deleteB);
      expect(deleteA.hashCode, deleteB.hashCode);
    });

    test('UserDataExport serializes strictly own data without partner fields (R1 & R4)', () {
      final ts = DateTime.utc(2026, 11, 28, 14, 30);
      final exportA = UserDataExport(
        exportedAt: ts,
        account: ExportedAccount(
          id: 'u1',
          email: 'sarah@exemple.fr',
          role: 'USER',
          status: 'ACTIVE',
          emailVerified: true,
          phoneVerified: false,
          hasCompletedProfile: true,
          createdAt: ts,
        ),
        profile: ExportedProfile(
          userId: 'u1',
          displayName: 'Sarah',
          bio: 'Bio',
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
          updatedAt: ts,
        ),
        consents: <ExportedConsent>[
          ExportedConsent(
            consentType: 'PRIVACY_POLICY',
            policyVersion: '2026-11',
            granted: true,
            grantedAt: ts,
          ),
        ],
        ownAnswers: <ExportedOwnAnswer>[
          ExportedOwnAnswer(
            journeyId: 'j1',
            tierNumber: 1,
            promptText: 'Question 1',
            selectedOptionLabel: 'Option A',
            textResponse: 'Ma réponse personnelle',
            submittedAt: ts,
          ),
        ],
        ownMessages: <ExportedOwnMessage>[
          ExportedOwnMessage(
            conversationId: 'c1',
            body: 'Bonjour',
            createdAt: ts,
          ),
        ],
      );

      final exportB = UserDataExport(
        exportedAt: ts,
        account: exportA.account,
        profile: exportA.profile,
        consents: List<ExportedConsent>.from(exportA.consents),
        ownAnswers: List<ExportedOwnAnswer>.from(exportA.ownAnswers),
        ownMessages: List<ExportedOwnMessage>.from(exportA.ownMessages),
      );
      expect(exportA, exportB);
      expect(exportA.hashCode, exportB.hashCode);

      final pretty = exportA.toPrettyJson();
      final decoded = jsonDecode(pretty) as Map<String, dynamic>;
      expect(
        decoded.keys.toSet(),
        <String>{
          'exportedAt',
          'account',
          'profile',
          'consents',
          'ownAnswers',
          'ownMessages',
        },
      );
      expect(pretty.contains('partnerAnswer'), isFalse);
      expect(pretty.contains('partnerAnswers'), isFalse);
    });
  });
}
