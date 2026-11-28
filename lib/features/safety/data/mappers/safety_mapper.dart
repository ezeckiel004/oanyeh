import 'package:oanyeh_api/oanyeh_api.dart';

import '../../domain/entities/blocked_user.dart';
import '../../domain/entities/delete_account_input.dart';
import '../../domain/entities/report_entities.dart';
import '../../domain/entities/safety_enums.dart';
import '../../domain/entities/user_data_export.dart';

/// Maps OpenAPI safety & block DTOs (`oanyeh_api`) to pure domain entities.
abstract final class SafetyMapper {
  static ReportContextType toApiContextType(ReportContextTypeOption option) {
    return switch (option) {
      ReportContextTypeOption.profile => ReportContextType.PROFILE,
      ReportContextTypeOption.chatMessage => ReportContextType.CHAT_MESSAGE,
      ReportContextTypeOption.journeyAnswer => ReportContextType.JOURNEY_ANSWER,
      ReportContextTypeOption.unknown =>
        ReportContextType.unknownDefaultOpenApi,
    };
  }

  static ReportContextTypeOption mapContextType(ReportContextType dto) {
    return switch (dto) {
      ReportContextType.PROFILE => ReportContextTypeOption.profile,
      ReportContextType.CHAT_MESSAGE => ReportContextTypeOption.chatMessage,
      ReportContextType.JOURNEY_ANSWER => ReportContextTypeOption.journeyAnswer,
      ReportContextType.unknownDefaultOpenApi =>
        ReportContextTypeOption.unknown,
    };
  }

  static ReportReason toApiReason(ReportReasonOption option) {
    return switch (option) {
      ReportReasonOption.harassment => ReportReason.HARASSMENT,
      ReportReasonOption.inappropriateContent =>
        ReportReason.INAPPROPRIATE_CONTENT,
      ReportReasonOption.underageSuspected => ReportReason.UNDERAGE_SUSPECTED,
      ReportReasonOption.spamScam => ReportReason.SPAM_SCAM,
      ReportReasonOption.hateSpeech => ReportReason.HATE_SPEECH,
      ReportReasonOption.other => ReportReason.OTHER,
      ReportReasonOption.unknown => ReportReason.unknownDefaultOpenApi,
    };
  }

  static ReportReasonOption mapReason(ReportReason dto) {
    return switch (dto) {
      ReportReason.HARASSMENT => ReportReasonOption.harassment,
      ReportReason.INAPPROPRIATE_CONTENT =>
        ReportReasonOption.inappropriateContent,
      ReportReason.UNDERAGE_SUSPECTED => ReportReasonOption.underageSuspected,
      ReportReason.SPAM_SCAM => ReportReasonOption.spamScam,
      ReportReason.HATE_SPEECH => ReportReasonOption.hateSpeech,
      ReportReason.OTHER => ReportReasonOption.other,
      ReportReason.unknownDefaultOpenApi => ReportReasonOption.unknown,
    };
  }

  static ReportStatusValue mapReportStatus(ReportStatus status) {
    return switch (status) {
      ReportStatus.OPEN => ReportStatusValue.open,
      ReportStatus.IN_REVIEW => ReportStatusValue.inReview,
      ReportStatus.RESOLVED => ReportStatusValue.resolved,
      ReportStatus.DISMISSED => ReportStatusValue.dismissed,
      ReportStatus.unknownDefaultOpenApi => ReportStatusValue.unknown,
    };
  }

  static BlockedUser toBlockedUser(BlockItemView dto) {
    return BlockedUser(
      blockedUserId: dto.blockedUserId,
      displayName: dto.displayName,
      createdAt: dto.createdAt,
    );
  }

  static CreateReportRequest toCreateReportRequest(CreateReportInput input) {
    return CreateReportRequest(
      reportedUserId: input.reportedUserId.trim(),
      contextType: toApiContextType(input.contextType),
      contextId: _normalizeOptionalText(input.contextId),
      reason: toApiReason(input.reason),
      details: _normalizeOptionalText(input.details),
      alsoBlock: input.alsoBlock,
    );
  }

  static ReportCreated toReportCreated(ReportCreatedResponse dto) {
    return ReportCreated(
      reportId: dto.reportId,
      status: mapReportStatus(dto.status),
      blocked: dto.blocked,
      createdAt: dto.createdAt,
    );
  }

  static DeleteAccountRequest toDeleteAccountRequest(DeleteAccountInput input) {
    return DeleteAccountRequest(
      currentPassword: input.currentPassword,
      confirmationText: input.confirmationText.trim(),
    );
  }

  static UserDataExport toUserDataExport(UserDataExportResponse dto) {
    return UserDataExport(
      exportedAt: dto.exportedAt,
      account: ExportedAccount(
        id: dto.account.id,
        email: dto.account.email,
        role: dto.account.role.value,
        status: dto.account.status.value,
        emailVerified: dto.account.emailVerified,
        phoneVerified: dto.account.phoneVerified,
        hasCompletedProfile: dto.account.hasCompletedProfile,
        createdAt: dto.account.createdAt,
      ),
      profile: ExportedProfile(
        userId: dto.profile.userId,
        displayName: dto.profile.displayName,
        bio: dto.profile.bio,
        city: dto.profile.city,
        countryCode: dto.profile.countryCode,
        hasCoordinates: dto.profile.hasCoordinates,
        searchRadiusKm: dto.profile.searchRadiusKm,
        avatarUrl: dto.profile.avatarUrl,
        age: dto.profile.age,
        gender: dto.profile.gender.value,
        seekingGenders: dto.profile.seekingGenders
            .map((Gender g) => g.value)
            .toList(growable: false),
        relationshipMode: dto.profile.relationshipMode.value,
        faithPreference: dto.profile.faithPreference.value,
        intentions: List<String>.unmodifiable(dto.profile.intentions),
        values: List<String>.unmodifiable(dto.profile.values),
        ageRangeMin: dto.profile.ageRangeMin,
        ageRangeMax: dto.profile.ageRangeMax,
        isDiscoverable: dto.profile.isDiscoverable,
        updatedAt: dto.profile.updatedAt,
      ),
      consents: dto.consents
          .map(
            (UserConsentView consent) => ExportedConsent(
              consentType: consent.consentType.value,
              policyVersion: consent.policyVersion,
              granted: consent.granted,
              grantedAt: consent.grantedAt,
              revokedAt: consent.revokedAt,
            ),
          )
          .toList(growable: false),
      ownAnswers: dto.ownAnswers
          .map(
            (ExportedOwnAnswerView answer) => ExportedOwnAnswer(
              journeyId: answer.journeyId,
              tierNumber: answer.tierNumber,
              promptText: answer.promptText,
              selectedOptionLabel: answer.selectedOptionLabel,
              textResponse: answer.textResponse,
              submittedAt: answer.submittedAt,
            ),
          )
          .toList(growable: false),
      ownMessages: dto.ownMessages
          .map(
            (ExportedOwnMessageView message) => ExportedOwnMessage(
              conversationId: message.conversationId,
              body: message.body,
              createdAt: message.createdAt,
            ),
          )
          .toList(growable: false),
    );
  }

  static String? _normalizeOptionalText(String? value) {
    if (value == null) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
