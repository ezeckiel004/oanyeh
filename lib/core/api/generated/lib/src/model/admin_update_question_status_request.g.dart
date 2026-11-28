// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'admin_update_question_status_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AdminUpdateQuestionStatusRequestCWProxy {
  AdminUpdateQuestionStatusRequest status(QuestionStatus status);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminUpdateQuestionStatusRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminUpdateQuestionStatusRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminUpdateQuestionStatusRequest call({QuestionStatus status});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAdminUpdateQuestionStatusRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAdminUpdateQuestionStatusRequest.copyWith.fieldName(...)`
class _$AdminUpdateQuestionStatusRequestCWProxyImpl
    implements _$AdminUpdateQuestionStatusRequestCWProxy {
  const _$AdminUpdateQuestionStatusRequestCWProxyImpl(this._value);

  final AdminUpdateQuestionStatusRequest _value;

  @override
  AdminUpdateQuestionStatusRequest status(QuestionStatus status) =>
      this(status: status);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AdminUpdateQuestionStatusRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AdminUpdateQuestionStatusRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  AdminUpdateQuestionStatusRequest call({
    Object? status = const $CopyWithPlaceholder(),
  }) {
    return AdminUpdateQuestionStatusRequest(
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as QuestionStatus,
    );
  }
}

extension $AdminUpdateQuestionStatusRequestCopyWith
    on AdminUpdateQuestionStatusRequest {
  /// Returns a callable class that can be used as follows: `instanceOfAdminUpdateQuestionStatusRequest.copyWith(...)` or like so:`instanceOfAdminUpdateQuestionStatusRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AdminUpdateQuestionStatusRequestCWProxy get copyWith =>
      _$AdminUpdateQuestionStatusRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AdminUpdateQuestionStatusRequest _$AdminUpdateQuestionStatusRequestFromJson(
  Map<String, dynamic> json,
) =>
    $checkedCreate('AdminUpdateQuestionStatusRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['status']);
      final val = AdminUpdateQuestionStatusRequest(
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$QuestionStatusEnumMap,
            v,
            unknownValue: QuestionStatus.unknownDefaultOpenApi,
          ),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AdminUpdateQuestionStatusRequestToJson(
  AdminUpdateQuestionStatusRequest instance,
) => <String, dynamic>{'status': _$QuestionStatusEnumMap[instance.status]!};

const _$QuestionStatusEnumMap = {
  QuestionStatus.DRAFT: 'DRAFT',
  QuestionStatus.PUBLISHED: 'PUBLISHED',
  QuestionStatus.ARCHIVED: 'ARCHIVED',
  QuestionStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
