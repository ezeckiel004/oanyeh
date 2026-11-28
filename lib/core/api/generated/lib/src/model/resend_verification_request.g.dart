// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resend_verification_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ResendVerificationRequestCWProxy {
  ResendVerificationRequest email(String email);

  ResendVerificationRequest channel(VerificationChannel channel);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ResendVerificationRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ResendVerificationRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  ResendVerificationRequest call({String email, VerificationChannel channel});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfResendVerificationRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfResendVerificationRequest.copyWith.fieldName(...)`
class _$ResendVerificationRequestCWProxyImpl
    implements _$ResendVerificationRequestCWProxy {
  const _$ResendVerificationRequestCWProxyImpl(this._value);

  final ResendVerificationRequest _value;

  @override
  ResendVerificationRequest email(String email) => this(email: email);

  @override
  ResendVerificationRequest channel(VerificationChannel channel) =>
      this(channel: channel);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ResendVerificationRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ResendVerificationRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  ResendVerificationRequest call({
    Object? email = const $CopyWithPlaceholder(),
    Object? channel = const $CopyWithPlaceholder(),
  }) {
    return ResendVerificationRequest(
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String,
      channel: channel == const $CopyWithPlaceholder()
          ? _value.channel
          // ignore: cast_nullable_to_non_nullable
          : channel as VerificationChannel,
    );
  }
}

extension $ResendVerificationRequestCopyWith on ResendVerificationRequest {
  /// Returns a callable class that can be used as follows: `instanceOfResendVerificationRequest.copyWith(...)` or like so:`instanceOfResendVerificationRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ResendVerificationRequestCWProxy get copyWith =>
      _$ResendVerificationRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ResendVerificationRequest _$ResendVerificationRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ResendVerificationRequest', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['email', 'channel']);
  final val = ResendVerificationRequest(
    email: $checkedConvert('email', (v) => v as String),
    channel: $checkedConvert(
      'channel',
      (v) => $enumDecode(
        _$VerificationChannelEnumMap,
        v,
        unknownValue: VerificationChannel.unknownDefaultOpenApi,
      ),
    ),
  );
  return val;
});

Map<String, dynamic> _$ResendVerificationRequestToJson(
  ResendVerificationRequest instance,
) => <String, dynamic>{
  'email': instance.email,
  'channel': _$VerificationChannelEnumMap[instance.channel]!,
};

const _$VerificationChannelEnumMap = {
  VerificationChannel.EMAIL: 'EMAIL',
  VerificationChannel.unknownDefaultOpenApi: 'unknown_default_open_api',
};
