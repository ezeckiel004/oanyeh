// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_created_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ReportCreatedResponseCWProxy {
  ReportCreatedResponse reportId(String reportId);

  ReportCreatedResponse status(ReportStatus status);

  ReportCreatedResponse blocked(bool blocked);

  ReportCreatedResponse createdAt(DateTime createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ReportCreatedResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ReportCreatedResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ReportCreatedResponse call({
    String reportId,
    ReportStatus status,
    bool blocked,
    DateTime createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfReportCreatedResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfReportCreatedResponse.copyWith.fieldName(...)`
class _$ReportCreatedResponseCWProxyImpl
    implements _$ReportCreatedResponseCWProxy {
  const _$ReportCreatedResponseCWProxyImpl(this._value);

  final ReportCreatedResponse _value;

  @override
  ReportCreatedResponse reportId(String reportId) => this(reportId: reportId);

  @override
  ReportCreatedResponse status(ReportStatus status) => this(status: status);

  @override
  ReportCreatedResponse blocked(bool blocked) => this(blocked: blocked);

  @override
  ReportCreatedResponse createdAt(DateTime createdAt) =>
      this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ReportCreatedResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ReportCreatedResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ReportCreatedResponse call({
    Object? reportId = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? blocked = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return ReportCreatedResponse(
      reportId: reportId == const $CopyWithPlaceholder()
          ? _value.reportId
          // ignore: cast_nullable_to_non_nullable
          : reportId as String,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as ReportStatus,
      blocked: blocked == const $CopyWithPlaceholder()
          ? _value.blocked
          // ignore: cast_nullable_to_non_nullable
          : blocked as bool,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $ReportCreatedResponseCopyWith on ReportCreatedResponse {
  /// Returns a callable class that can be used as follows: `instanceOfReportCreatedResponse.copyWith(...)` or like so:`instanceOfReportCreatedResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ReportCreatedResponseCWProxy get copyWith =>
      _$ReportCreatedResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportCreatedResponse _$ReportCreatedResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ReportCreatedResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['reportId', 'status', 'blocked', 'createdAt'],
  );
  final val = ReportCreatedResponse(
    reportId: $checkedConvert('reportId', (v) => v as String),
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(
        _$ReportStatusEnumMap,
        v,
        unknownValue: ReportStatus.unknownDefaultOpenApi,
      ),
    ),
    blocked: $checkedConvert('blocked', (v) => v as bool),
    createdAt: $checkedConvert('createdAt', (v) => DateTime.parse(v as String)),
  );
  return val;
});

Map<String, dynamic> _$ReportCreatedResponseToJson(
  ReportCreatedResponse instance,
) => <String, dynamic>{
  'reportId': instance.reportId,
  'status': _$ReportStatusEnumMap[instance.status]!,
  'blocked': instance.blocked,
  'createdAt': instance.createdAt.toIso8601String(),
};

const _$ReportStatusEnumMap = {
  ReportStatus.OPEN: 'OPEN',
  ReportStatus.IN_REVIEW: 'IN_REVIEW',
  ReportStatus.RESOLVED: 'RESOLVED',
  ReportStatus.DISMISSED: 'DISMISSED',
  ReportStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
