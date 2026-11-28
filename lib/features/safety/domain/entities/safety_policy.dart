import 'safety_enums.dart';

/// Pure validation issues for safety forms (mapped to French l10n in presentation).
enum SafetyValidationIssue {
  reportedUserIdRequired,
  reportedUserIdInvalid,
  contextTypeUnsupported,
  contextIdInvalid,
  reportReasonUnsupported,
  reportDetailsTooLong,
  deletePasswordRequired,
  deleteConfirmationMismatch,
}

/// Pure domain rules for safety reporting and RGPD account deletion (R4).
abstract final class SafetyPolicy {
  static const String deleteConfirmationKeyword = 'SUPPRIMER';
  static const int maxReportDetailsLength = 1000;

  static final RegExp _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  static bool isValidUuid(String raw) => _uuidRegex.hasMatch(raw.trim());

  static SafetyValidationIssue? validateReportedUserId(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return SafetyValidationIssue.reportedUserIdRequired;
    }
    if (!isValidUuid(trimmed)) {
      return SafetyValidationIssue.reportedUserIdInvalid;
    }
    return null;
  }

  static SafetyValidationIssue? validateContextType(
    ReportContextTypeOption contextType,
  ) {
    if (contextType == ReportContextTypeOption.unknown) {
      return SafetyValidationIssue.contextTypeUnsupported;
    }
    return null;
  }

  static SafetyValidationIssue? validateContextId(String? raw) {
    if (raw == null) {
      return null;
    }
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }
    if (!isValidUuid(trimmed)) {
      return SafetyValidationIssue.contextIdInvalid;
    }
    return null;
  }

  static SafetyValidationIssue? validateReason(ReportReasonOption reason) {
    if (reason == ReportReasonOption.unknown) {
      return SafetyValidationIssue.reportReasonUnsupported;
    }
    return null;
  }

  static SafetyValidationIssue? validateReportDetails(String? raw) {
    if (raw == null) {
      return null;
    }
    if (raw.trim().length > maxReportDetailsLength) {
      return SafetyValidationIssue.reportDetailsTooLong;
    }
    return null;
  }

  static SafetyValidationIssue? validateDeletePassword(String raw) {
    if (raw.isEmpty) {
      return SafetyValidationIssue.deletePasswordRequired;
    }
    return null;
  }

  static SafetyValidationIssue? validateDeleteConfirmation(String raw) {
    if (raw.trim() != deleteConfirmationKeyword) {
      return SafetyValidationIssue.deleteConfirmationMismatch;
    }
    return null;
  }
}
