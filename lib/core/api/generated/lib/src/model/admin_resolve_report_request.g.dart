// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_resolve_report_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminResolveReportRequestCWProxy {
  AdminResolveReportRequest status(AdminResolveReportRequestStatusEnum status);

  AdminResolveReportRequest moderationAction(ModerationAction moderationAction);

  AdminResolveReportRequest moderatorNote(String? moderatorNote);

  AdminResolveReportRequest suspensionDays(int? suspensionDays);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminResolveReportRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminResolveReportRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminResolveReportRequest call({
    AdminResolveReportRequestStatusEnum status,
    ModerationAction moderationAction,
    String? moderatorNote,
    int? suspensionDays,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminResolveReportRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminResolveReportRequest.copyWith.fieldName(...)`
class _$AdminResolveReportRequestCWProxyImpl
    implements _$AdminResolveReportRequestCWProxy {
  const _$AdminResolveReportRequestCWProxyImpl(this._value);

  final AdminResolveReportRequest _value;

  @override
  AdminResolveReportRequest status(
    AdminResolveReportRequestStatusEnum status,
  ) => this(status: status);

  @override
  AdminResolveReportRequest moderationAction(
    ModerationAction moderationAction,
  ) => this(moderationAction: moderationAction);

  @override
  AdminResolveReportRequest moderatorNote(String? moderatorNote) =>
      this(moderatorNote: moderatorNote);

  @override
  AdminResolveReportRequest suspensionDays(int? suspensionDays) =>
      this(suspensionDays: suspensionDays);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminResolveReportRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminResolveReportRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminResolveReportRequest call({
    Object? status = const $CopyWithPlaceholder(),
    Object? moderationAction = const $CopyWithPlaceholder(),
    Object? moderatorNote = const $CopyWithPlaceholder(),
    Object? suspensionDays = const $CopyWithPlaceholder(),
  }) {
    return AdminResolveReportRequest(
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as AdminResolveReportRequestStatusEnum,
      moderationAction: moderationAction == const $CopyWithPlaceholder()
          ? _value.moderationAction
          // ignore: cast_nullable_to_non_nullable
          : moderationAction as ModerationAction,
      moderatorNote: moderatorNote == const $CopyWithPlaceholder()
          ? _value.moderatorNote
          // ignore: cast_nullable_to_non_nullable
          : moderatorNote as String?,
      suspensionDays: suspensionDays == const $CopyWithPlaceholder()
          ? _value.suspensionDays
          // ignore: cast_nullable_to_non_nullable
          : suspensionDays as int?,
    );
  }
}

extension $AdminResolveReportRequestCopyWith on AdminResolveReportRequest {
  /// Returns a callable class that can be used as follows: `instanceOfAdminResolveReportRequest.copyWith(...)` or like so:`instanceOfAdminResolveReportRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminResolveReportRequestCWProxy get copyWith =>
      _$AdminResolveReportRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminResolveReportRequest _$AdminResolveReportRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('AdminResolveReportRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['status', 'moderationAction']);
  final val = AdminResolveReportRequest(
    status: $checkedConvert(
      'status',
      (v) => $enumDecode(
        _$AdminResolveReportRequestStatusEnumEnumMap,
        v,
        unknownValue: AdminResolveReportRequestStatusEnum.unknownDefaultOpenApi,
      ),
    ),
    moderationAction: $checkedConvert(
      'moderationAction',
      (v) => $enumDecode(
        _$ModerationActionEnumMap,
        v,
        unknownValue: ModerationAction.unknownDefaultOpenApi,
      ),
    ),
    moderatorNote: $checkedConvert('moderatorNote', (v) => v as String?),
    suspensionDays: $checkedConvert(
      'suspensionDays',
      (v) => (v as num?)?.toInt(),
    ),
  );
  return val;
});

Map<String, dynamic> _$AdminResolveReportRequestToJson(
  AdminResolveReportRequest instance,
) => <String, dynamic>{
  'status': _$AdminResolveReportRequestStatusEnumEnumMap[instance.status]!,
  'moderationAction': _$ModerationActionEnumMap[instance.moderationAction]!,
  'moderatorNote': ?instance.moderatorNote,
  'suspensionDays': ?instance.suspensionDays,
};

const _$AdminResolveReportRequestStatusEnumEnumMap = {
  AdminResolveReportRequestStatusEnum.IN_REVIEW: 'IN_REVIEW',
  AdminResolveReportRequestStatusEnum.RESOLVED: 'RESOLVED',
  AdminResolveReportRequestStatusEnum.DISMISSED: 'DISMISSED',
  AdminResolveReportRequestStatusEnum.unknownDefaultOpenApi:
      'unknown_default_open_api',
};

const _$ModerationActionEnumMap = {
  ModerationAction.NONE: 'NONE',
  ModerationAction.WARNING: 'WARNING',
  ModerationAction.SUSPEND_USER: 'SUSPEND_USER',
  ModerationAction.BAN_USER: 'BAN_USER',
  ModerationAction.unknownDefaultOpenApi: 'unknown_default_open_api',
};
