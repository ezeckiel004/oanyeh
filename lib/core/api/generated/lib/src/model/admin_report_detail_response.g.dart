// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_report_detail_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminReportDetailResponseCWProxy {
  AdminReportDetailResponse reportId(String reportId);

  AdminReportDetailResponse reporterId(String reporterId);

  AdminReportDetailResponse reportedUserId(String reportedUserId);

  AdminReportDetailResponse contextType(ReportContextType contextType);

  AdminReportDetailResponse contextId(String? contextId);

  AdminReportDetailResponse reportedSnippet(String? reportedSnippet);

  AdminReportDetailResponse reason(ReportReason reason);

  AdminReportDetailResponse details(String? details);

  AdminReportDetailResponse status(ReportStatus status);

  AdminReportDetailResponse moderationAction(
    ModerationAction? moderationAction,
  );

  AdminReportDetailResponse moderatorNote(String? moderatorNote);

  AdminReportDetailResponse createdAt(DateTime createdAt);

  AdminReportDetailResponse resolvedAt(DateTime? resolvedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminReportDetailResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminReportDetailResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminReportDetailResponse call({
    String reportId,
    String reporterId,
    String reportedUserId,
    ReportContextType contextType,
    String? contextId,
    String? reportedSnippet,
    ReportReason reason,
    String? details,
    ReportStatus status,
    ModerationAction? moderationAction,
    String? moderatorNote,
    DateTime createdAt,
    DateTime? resolvedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminReportDetailResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminReportDetailResponse.copyWith.fieldName(...)`
class _$AdminReportDetailResponseCWProxyImpl
    implements _$AdminReportDetailResponseCWProxy {
  const _$AdminReportDetailResponseCWProxyImpl(this._value);

  final AdminReportDetailResponse _value;

  @override
  AdminReportDetailResponse reportId(String reportId) =>
      this(reportId: reportId);

  @override
  AdminReportDetailResponse reporterId(String reporterId) =>
      this(reporterId: reporterId);

  @override
  AdminReportDetailResponse reportedUserId(String reportedUserId) =>
      this(reportedUserId: reportedUserId);

  @override
  AdminReportDetailResponse contextType(ReportContextType contextType) =>
      this(contextType: contextType);

  @override
  AdminReportDetailResponse contextId(String? contextId) =>
      this(contextId: contextId);

  @override
  AdminReportDetailResponse reportedSnippet(String? reportedSnippet) =>
      this(reportedSnippet: reportedSnippet);

  @override
  AdminReportDetailResponse reason(ReportReason reason) => this(reason: reason);

  @override
  AdminReportDetailResponse details(String? details) => this(details: details);

  @override
  AdminReportDetailResponse status(ReportStatus status) => this(status: status);

  @override
  AdminReportDetailResponse moderationAction(
    ModerationAction? moderationAction,
  ) => this(moderationAction: moderationAction);

  @override
  AdminReportDetailResponse moderatorNote(String? moderatorNote) =>
      this(moderatorNote: moderatorNote);

  @override
  AdminReportDetailResponse createdAt(DateTime createdAt) =>
      this(createdAt: createdAt);

  @override
  AdminReportDetailResponse resolvedAt(DateTime? resolvedAt) =>
      this(resolvedAt: resolvedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminReportDetailResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminReportDetailResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminReportDetailResponse call({
    Object? reportId = const $CopyWithPlaceholder(),
    Object? reporterId = const $CopyWithPlaceholder(),
    Object? reportedUserId = const $CopyWithPlaceholder(),
    Object? contextType = const $CopyWithPlaceholder(),
    Object? contextId = const $CopyWithPlaceholder(),
    Object? reportedSnippet = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? details = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? moderationAction = const $CopyWithPlaceholder(),
    Object? moderatorNote = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
    Object? resolvedAt = const $CopyWithPlaceholder(),
  }) {
    return AdminReportDetailResponse(
      reportId: reportId == const $CopyWithPlaceholder()
          ? _value.reportId
          // ignore: cast_nullable_to_non_nullable
          : reportId as String,
      reporterId: reporterId == const $CopyWithPlaceholder()
          ? _value.reporterId
          // ignore: cast_nullable_to_non_nullable
          : reporterId as String,
      reportedUserId: reportedUserId == const $CopyWithPlaceholder()
          ? _value.reportedUserId
          // ignore: cast_nullable_to_non_nullable
          : reportedUserId as String,
      contextType: contextType == const $CopyWithPlaceholder()
          ? _value.contextType
          // ignore: cast_nullable_to_non_nullable
          : contextType as ReportContextType,
      contextId: contextId == const $CopyWithPlaceholder()
          ? _value.contextId
          // ignore: cast_nullable_to_non_nullable
          : contextId as String?,
      reportedSnippet: reportedSnippet == const $CopyWithPlaceholder()
          ? _value.reportedSnippet
          // ignore: cast_nullable_to_non_nullable
          : reportedSnippet as String?,
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as ReportReason,
      details: details == const $CopyWithPlaceholder()
          ? _value.details
          // ignore: cast_nullable_to_non_nullable
          : details as String?,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as ReportStatus,
      moderationAction: moderationAction == const $CopyWithPlaceholder()
          ? _value.moderationAction
          // ignore: cast_nullable_to_non_nullable
          : moderationAction as ModerationAction?,
      moderatorNote: moderatorNote == const $CopyWithPlaceholder()
          ? _value.moderatorNote
          // ignore: cast_nullable_to_non_nullable
          : moderatorNote as String?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
      resolvedAt: resolvedAt == const $CopyWithPlaceholder()
          ? _value.resolvedAt
          // ignore: cast_nullable_to_non_nullable
          : resolvedAt as DateTime?,
    );
  }
}

extension $AdminReportDetailResponseCopyWith on AdminReportDetailResponse {
  /// Returns a callable class that can be used as follows: `instanceOfAdminReportDetailResponse.copyWith(...)` or like so:`instanceOfAdminReportDetailResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminReportDetailResponseCWProxy get copyWith =>
      _$AdminReportDetailResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminReportDetailResponse _$AdminReportDetailResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminReportDetailResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'reportId',
      'reporterId',
      'reportedUserId',
      'contextType',
      'reason',
      'status',
      'createdAt',
    ],
  );
  final val = AdminReportDetailResponse(
    reportId: $checkedConvert('reportId', (v) => v as String),
    reporterId: $checkedConvert('reporterId', (v) => v as String),
    reportedUserId: $checkedConvert('reportedUserId', (v) => v as String),
    contextType: $checkedConvert(
      'contextType',
      (v) => $enumDecode(
        _$ReportContextTypeEnumMap,
        v,
        unknownValue: ReportContextType.unknownDefaultOpenApi,
      ),
    ),
    contextId: $checkedConvert('contextId', (v) => v as String?),
    reportedSnippet: $checkedConvert('reportedSnippet', (v) => v as String?),
    reason: $checkedConvert(
      'reason',
      (v) => $enumDecode(
        _$ReportReasonEnumMap,
        v,
        unknownValue: ReportReason.unknownDefaultOpenApi,
      ),
    ),
    details: $checkedConvert('details', (v) => v as String?),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(
        _$ReportStatusEnumMap,
        v,
        unknownValue: ReportStatus.unknownDefaultOpenApi,
      ),
    ),
    moderationAction: $checkedConvert(
      'moderationAction',
      (v) => $enumDecodeNullable(
        _$ModerationActionEnumMap,
        v,
        unknownValue: ModerationAction.unknownDefaultOpenApi,
      ),
    ),
    moderatorNote: $checkedConvert('moderatorNote', (v) => v as String?),
    createdAt: $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
    resolvedAt: $checkedConvert(
      'resolvedAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminReportDetailResponseToJson(
  AdminReportDetailResponse instance,
) => <String, dynamic>{
  'reportId': instance.reportId,
  'reporterId': instance.reporterId,
  'reportedUserId': instance.reportedUserId,
  'contextType': _$ReportContextTypeEnumMap[instance.contextType]!,
  'contextId': ?instance.contextId,
  'reportedSnippet': ?instance.reportedSnippet,
  'reason': _$ReportReasonEnumMap[instance.reason]!,
  'details': ?instance.details,
  'status': _$ReportStatusEnumMap[instance.status]!,
  'moderationAction': ?_$ModerationActionEnumMap[instance.moderationAction],
  'moderatorNote': ?instance.moderatorNote,
  'createdAt': instance.createdAt.toIso8601String(),
  'resolvedAt': ?instance.resolvedAt?.toIso8601String(),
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

const _$ModerationActionEnumMap = {
  ModerationAction.NONE: 'NONE',
  ModerationAction.WARNING: 'WARNING',
  ModerationAction.SUSPEND_USER: 'SUSPEND_USER',
  ModerationAction.BAN_USER: 'BAN_USER',
  ModerationAction.unknownDefaultOpenApi: 'unknown_default_open_api',
};
