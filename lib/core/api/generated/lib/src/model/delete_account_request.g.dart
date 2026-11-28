// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_account_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$DeleteAccountRequestCWProxy {
  DeleteAccountRequest currentPassword(String currentPassword);

  DeleteAccountRequest confirmationText(String confirmationText);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DeleteAccountRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DeleteAccountRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  DeleteAccountRequest call({String currentPassword, String confirmationText});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfDeleteAccountRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfDeleteAccountRequest.copyWith.fieldName(...)`
class _$DeleteAccountRequestCWProxyImpl
    implements _$DeleteAccountRequestCWProxy {
  const _$DeleteAccountRequestCWProxyImpl(this._value);

  final DeleteAccountRequest _value;

  @override
  DeleteAccountRequest currentPassword(String currentPassword) =>
      this(currentPassword: currentPassword);

  @override
  DeleteAccountRequest confirmationText(String confirmationText) =>
      this(confirmationText: confirmationText);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `DeleteAccountRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// DeleteAccountRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  DeleteAccountRequest call({
    Object? currentPassword = const $CopyWithPlaceholder(),
    Object? confirmationText = const $CopyWithPlaceholder(),
  }) {
    return DeleteAccountRequest(
      currentPassword: currentPassword == const $CopyWithPlaceholder()
          ? _value.currentPassword
          // ignore: cast_nullable_to_non_nullable
          : currentPassword as String,
      confirmationText: confirmationText == const $CopyWithPlaceholder()
          ? _value.confirmationText
          // ignore: cast_nullable_to_non_nullable
          : confirmationText as String,
    );
  }
}

extension $DeleteAccountRequestCopyWith on DeleteAccountRequest {
  /// Returns a callable class that can be used as follows: `instanceOfDeleteAccountRequest.copyWith(...)` or like so:`instanceOfDeleteAccountRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$DeleteAccountRequestCWProxy get copyWith =>
      _$DeleteAccountRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteAccountRequest _$DeleteAccountRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('DeleteAccountRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['currentPassword', 'confirmationText']);
  final val = DeleteAccountRequest(
    currentPassword: $checkedConvert('currentPassword', (v) => v as String),
    confirmationText: $checkedConvert('confirmationText', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$DeleteAccountRequestToJson(
  DeleteAccountRequest instance,
) => <String, dynamic>{
  'currentPassword': instance.currentPassword,
  'confirmationText': instance.confirmationText,
};
