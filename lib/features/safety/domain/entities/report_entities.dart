import 'safety_enums.dart';

/// Input payload to submit a safety report via `POST /api/v1/safety/reports`.
class CreateReportInput {
  const CreateReportInput({
    required this.reportedUserId,
    required this.contextType,
    this.contextId,
    required this.reason,
    this.details,
    this.alsoBlock = true,
  });

  final String reportedUserId;
  final ReportContextTypeOption contextType;
  final String? contextId;
  final ReportReasonOption reason;
  final String? details;
  final bool alsoBlock;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is CreateReportInput &&
            other.reportedUserId == reportedUserId &&
            other.contextType == contextType &&
            other.contextId == contextId &&
            other.reason == reason &&
            other.details == details &&
            other.alsoBlock == alsoBlock;
  }

  @override
  int get hashCode => Object.hash(
        reportedUserId,
        contextType,
        contextId,
        reason,
        details,
        alsoBlock,
      );
}

/// Confirmation returned after registering a safety report.
class ReportCreated {
  const ReportCreated({
    required this.reportId,
    required this.status,
    required this.blocked,
    required this.createdAt,
  });

  final String reportId;
  final ReportStatusValue status;
  final bool blocked;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ReportCreated &&
            other.reportId == reportId &&
            other.status == status &&
            other.blocked == blocked &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(reportId, status, blocked, createdAt);
}
