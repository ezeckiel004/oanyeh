// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'verify_contact_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$VerifyContactRequestCWProxy {
  VerifyContactRequest email(String email);

  VerifyContactRequest channel(VerificationChannel channel);

  VerifyContactRequest code(String code);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `VerifyContactRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// VerifyContactRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  VerifyContactRequest call({
    String email,
    VerificationChannel channel,
    String code,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfVerifyContactRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfVerifyContactRequest.copyWith.fieldName(...)`
class _$VerifyContactRequestCWProxyImpl
    implements _$VerifyContactRequestCWProxy {
  const _$VerifyContactRequestCWProxyImpl(this._value);

  final VerifyContactRequest _value;

  @override
  VerifyContactRequest email(String email) => this(email: email);

  @override
  VerifyContactRequest channel(VerificationChannel channel) =>
      this(channel: channel);

  @override
  VerifyContactRequest code(String code) => this(code: code);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `VerifyContactRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// VerifyContactRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  VerifyContactRequest call({
    Object? email = const $CopyWithPlaceholder(),
    Object? channel = const $CopyWithPlaceholder(),
    Object? code = const $CopyWithPlaceholder(),
  }) {
    return VerifyContactRequest(
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String,
      channel: channel == const $CopyWithPlaceholder()
          ? _value.channel
          // ignore: cast_nullable_to_non_nullable
          : channel as VerificationChannel,
      code: code == const $CopyWithPlaceholder()
          ? _value.code
          // ignore: cast_nullable_to_non_nullable
          : code as String,
    );
  }
}

extension $VerifyContactRequestCopyWith on VerifyContactRequest {
  /// Returns a callable class that can be used as follows: `instanceOfVerifyContactRequest.copyWith(...)` or like so:`instanceOfVerifyContactRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$VerifyContactRequestCWProxy get copyWith =>
      _$VerifyContactRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VerifyContactRequest _$VerifyContactRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('VerifyContactRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['email', 'channel', 'code']);
  final val = VerifyContactRequest(
    email: $checkedConvert('email', (v) => v as String),
    channel: $checkedConvert(
      'channel',
      (v) => $enumDecode(
        _$VerificationChannelEnumMap,
        v,
        unknownValue: VerificationChannel.unknownDefaultOpenApi,
      ),
    ),
    code: $checkedConvert('code', (v) => v as String),
  );
  return val;
});

Map<String, dynamic> _$VerifyContactRequestToJson(
  VerifyContactRequest instance,
) => <String, dynamic>{
  'email': instance.email,
  'channel': _$VerificationChannelEnumMap[instance.channel]!,
  'code': instance.code,
};

const _$VerificationChannelEnumMap = {
  VerificationChannel.EMAIL: 'EMAIL',
  VerificationChannel.unknownDefaultOpenApi: 'unknown_default_open_api',
};
