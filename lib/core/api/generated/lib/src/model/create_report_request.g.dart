// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_report_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$CreateReportRequestCWProxy {
  CreateReportRequest reportedUserId(String reportedUserId);

  CreateReportRequest contextType(ReportContextType contextType);

  CreateReportRequest contextId(String? contextId);

  CreateReportRequest reason(ReportReason reason);

  CreateReportRequest details(String? details);

  CreateReportRequest alsoBlock(bool? alsoBlock);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateReportRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateReportRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateReportRequest call({
    String reportedUserId,
    ReportContextType contextType,
    String? contextId,
    ReportReason reason,
    String? details,
    bool? alsoBlock,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfCreateReportRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfCreateReportRequest.copyWith.fieldName(...)`
class _$CreateReportRequestCWProxyImpl implements _$CreateReportRequestCWProxy {
  const _$CreateReportRequestCWProxyImpl(this._value);

  final CreateReportRequest _value;

  @override
  CreateReportRequest reportedUserId(String reportedUserId) =>
      this(reportedUserId: reportedUserId);

  @override
  CreateReportRequest contextType(ReportContextType contextType) =>
      this(contextType: contextType);

  @override
  CreateReportRequest contextId(String? contextId) =>
      this(contextId: contextId);

  @override
  CreateReportRequest reason(ReportReason reason) => this(reason: reason);

  @override
  CreateReportRequest details(String? details) => this(details: details);

  @override
  CreateReportRequest alsoBlock(bool? alsoBlock) => this(alsoBlock: alsoBlock);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `CreateReportRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// CreateReportRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  CreateReportRequest call({
    Object? reportedUserId = const $CopyWithPlaceholder(),
    Object? contextType = const $CopyWithPlaceholder(),
    Object? contextId = const $CopyWithPlaceholder(),
    Object? reason = const $CopyWithPlaceholder(),
    Object? details = const $CopyWithPlaceholder(),
    Object? alsoBlock = const $CopyWithPlaceholder(),
  }) {
    return CreateReportRequest(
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
      reason: reason == const $CopyWithPlaceholder()
          ? _value.reason
          // ignore: cast_nullable_to_non_nullable
          : reason as ReportReason,
      details: details == const $CopyWithPlaceholder()
          ? _value.details
          // ignore: cast_nullable_to_non_nullable
          : details as String?,
      alsoBlock: alsoBlock == const $CopyWithPlaceholder()
          ? _value.alsoBlock
          // ignore: cast_nullable_to_non_nullable
          : alsoBlock as bool?,
    );
  }
}

extension $CreateReportRequestCopyWith on CreateReportRequest {
  /// Returns a callable class that can be used as follows: `instanceOfCreateReportRequest.copyWith(...)` or like so:`instanceOfCreateReportRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$CreateReportRequestCWProxy get copyWith =>
      _$CreateReportRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateReportRequest _$CreateReportRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('CreateReportRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['reportedUserId', 'contextType', 'reason'],
      );
      final val = CreateReportRequest(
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
        reason: $checkedConvert(
          'reason',
          (v) => $enumDecode(
            _$ReportReasonEnumMap,
            v,
            unknownValue: ReportReason.unknownDefaultOpenApi,
          ),
        ),
        details: $checkedConvert('details', (v) => v as String?),
        alsoBlock: $checkedConvert('alsoBlock', (v) => v as bool? ?? true),
      );
      return val;
    });

Map<String, dynamic> _$CreateReportRequestToJson(
  CreateReportRequest instance,
) => <String, dynamic>{
  'reportedUserId': instance.reportedUserId,
  'contextType': _$ReportContextTypeEnumMap[instance.contextType]!,
  'contextId': ?instance.contextId,
  'reason': _$ReportReasonEnumMap[instance.reason]!,
  'details': ?instance.details,
  'alsoBlock': ?instance.alsoBlock,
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
