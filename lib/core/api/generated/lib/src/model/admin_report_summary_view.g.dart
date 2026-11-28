// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_report_summary_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminReportSummaryViewCWProxy {
  AdminReportSummaryView reportId(String reportId);

  AdminReportSummaryView contextType(ReportContextType contextType);

  AdminReportSummaryView reason(ReportReason reason);

  AdminReportSummaryView status(ReportStatus status);

  AdminReportSummaryView reportedUserId(String reportedUserId);

  AdminReportSummaryView createdAt(DateTime createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminReportSummaryView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminReportSummaryView(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminReportSummaryView call({
    String reportId,
    ReportContextType contextType,
    ReportReason reason,
    ReportStatus status,
    String reportedUserId,
    DateTime createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminReportSummaryView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminReportSummaryView.copyWith.fieldName(...)`
class _$AdminReportSummaryViewCWProxyImpl
    implements _$AdminReportSummaryViewCWProxy {
  const _$AdminReportSummaryViewCWProxyImpl(this._value);

  final AdminReportSummaryView _value;

  @override
  AdminReportSummaryView reportId(String reportId) => this(reportId: reportId);

  @override
  AdminReportSummaryView contextType(ReportContextType contextType) =>
      this(contextType: contextType);

  @override
  AdminReportSummaryView reason(ReportReason reason) => this(reason: reason);

  @override
  AdminReportSummaryView status(ReportStatus status) => this(status: status);

  @override
  AdminReportSummaryView reportedUserId(String reportedUserId) =>
      this(reportedUserId: reportedUserId);

  @override
  AdminReportSummaryView createdAt(DateTime createdAt) =>
      this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminReportSummaryView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminReportSummaryView(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminReportSummaryView call({
    Object? reportId = const $CopyWithPlaceholder(),
    Object? contextType = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? reportedUserId = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return AdminReportSummaryView(
      reportId: reportId == const $CopyWithPlaceholder()
          ? _value.reportId
          // ignore: cast_nullable_to_non_nullable
          : reportId as String,
      contextType: contextType == const $CopyWithPlaceholder()
          ? _value.contextType
          // ignore: cast_nullable_to_non_nullable
          : contextType as ReportContextType,
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as ReportReason,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as ReportStatus,
      reportedUserId: reportedUserId == const $CopyWithPlaceholder()
          ? _value.reportedUserId
          // ignore: cast_nullable_to_non_nullable
          : reportedUserId as String,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $AdminReportSummaryViewCopyWith on AdminReportSummaryView {
  /// Returns a callable class that can be used as follows: `instanceOfAdminReportSummaryView.copyWith(...)` or like so:`instanceOfAdminReportSummaryView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminReportSummaryViewCWProxy get copyWith =>
      _$AdminReportSummaryViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminReportSummaryView _$AdminReportSummaryViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminReportSummaryView', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'reportId',
      'contextType',
      'reason',
      'status',
      'reportedUserId',
      'createdAt',
    ],
  );
  final val = AdminReportSummaryView(
    reportId: $checkedConvert('reportId', (v) => v as String),
    contextType: $checkedConvert(
      'contextType',
      (v) => $enumDecode(
        _$ReportContextTypeEnumMap,
        v,
        unknownValue: ReportContextType.unknownDefaultOpenApi,
      ),
    ),
    reason: $checkedConvert(
      'reason',
      (v) => $enumDecode(
        _$ReportReasonEnumMap,
        v,
        unknownValue: ReportReason.unknownDefaultOpenApi,
      ),
    ),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(
        _$ReportStatusEnumMap,
        v,
        unknownValue: ReportStatus.unknownDefaultOpenApi,
      ),
    ),
    reportedUserId: $checkedConvert('reportedUserId', (v) => v as String),
    createdAt: $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$AdminReportSummaryViewToJson(
  AdminReportSummaryView instance,
) => <String, dynamic>{
  'reportId': instance.reportId,
  'contextType': _$ReportContextTypeEnumMap[instance.contextType]!,
  'reason': _$ReportReasonEnumMap[instance.reason]!,
  'status': _$ReportStatusEnumMap[instance.status]!,
  'reportedUserId': instance.reportedUserId,
  'createdAt': instance.createdAt.toIso8601String(),
};

const _$ReportContextTypeEnumMap = {
  ReportContextType.PROFILE: 'PROFILE',
  ReportContextType.CHAT_MESSAGE: 'CHAT_MESSAGE',
  ReportContextType.JOURNEY_ANSWER: 'JOURNEY_ANSWER',
  ReportContextType.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ReportReasonEnumMap = {
  ReportReason.HARASSMENT: 'HARASSMENT',
  ReportReason.INAPPROPRIATE_CONTENT: 'INAPPROPRIATE_CONTENT',
  ReportReason.UNDERAGE_SUSPECTED: 'UNDERAGE_SUSPECTED',
  ReportReason.SPAM_SCAM: 'SPAM_SCAM',
  ReportReason.HATE_SPEECH: 'HATE_SPEECH',
  ReportReason.OTHER: 'OTHER',
  ReportReason.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$ReportStatusEnumMap = {
  ReportStatus.OPEN: 'OPEN',
  ReportStatus.IN_REVIEW: 'IN_REVIEW',
  ReportStatus.RESOLVED: 'RESOLVED',
  ReportStatus.DISMISSED: 'DISMISSED',
  ReportStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
