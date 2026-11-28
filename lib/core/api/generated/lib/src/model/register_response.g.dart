// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RegisterResponseCWProxy {
  RegisterResponse userId(String userId);

  RegisterResponse status(AccountStatus status);

  RegisterResponse verificationChannel(VerificationChannel verificationChannel);

  RegisterResponse verificationExpiresAt(DateTime verificationExpiresAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RegisterResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RegisterResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  RegisterResponse call({
    String userId,
    AccountStatus status,
    VerificationChannel verificationChannel,
    DateTime verificationExpiresAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfRegisterResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfRegisterResponse.copyWith.fieldName(...)`
class _$RegisterResponseCWProxyImpl implements _$RegisterResponseCWProxy {
  const _$RegisterResponseCWProxyImpl(this._value);

  final RegisterResponse _value;

  @override
  RegisterResponse userId(String userId) => this(userId: userId);

  @override
  RegisterResponse status(AccountStatus status) => this(status: status);

  @override
  RegisterResponse verificationChannel(
    VerificationChannel verificationChannel,
  ) => this(verificationChannel: verificationChannel);

  @override
  RegisterResponse verificationExpiresAt(DateTime verificationExpiresAt) =>
      this(verificationExpiresAt: verificationExpiresAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RegisterResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RegisterResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  RegisterResponse call({
    Object? userId = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? verificationChannel = const $CopyWithPlaceholder(),
    Object? verificationExpiresAt = const $CopyWithPlaceholder(),
  }) {
    return RegisterResponse(
      userId: userId == const $CopyWithPlaceholder()
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as String,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as AccountStatus,
      verificationChannel: verificationChannel == const $CopyWithPlaceholder()
          ? _value.verificationChannel
          // ignore: cast_nullable_to_non_nullable
          : verificationChannel as VerificationChannel,
      verificationExpiresAt:
          verificationExpiresAt == const $CopyWithPlaceholder()
          ? _value.verificationExpiresAt
          // ignore: cast_nullable_to_non_nullable
          : verificationExpiresAt as DateTime,
    );
  }
}

extension $RegisterResponseCopyWith on RegisterResponse {
  /// Returns a callable class that can be used as follows: `instanceOfRegisterResponse.copyWith(...)` or like so:`instanceOfRegisterResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RegisterResponseCWProxy get copyWith => _$RegisterResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterResponse _$RegisterResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RegisterResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'userId',
          'status',
          'verificationChannel',
          'verificationExpiresAt',
        ],
      );
      final val = RegisterResponse(
        userId: $checkedConvert('userId', (v) => v as String),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$AccountStatusEnumMap,
            v,
            unknownValue: AccountStatus.unknownDefaultOpenApi,
          ),
        ),
        verificationChannel: $checkedConvert(
          'verificationChannel',
          (v) => $enumDecode(
            _$VerificationChannelEnumMap,
            v,
            unknownValue: VerificationChannel.unknownDefaultOpenApi,
          ),
        ),
        verificationExpiresAt: $checkedConvert(
          'verificationExpiresAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$RegisterResponseToJson(RegisterResponse instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'status': _$AccountStatusEnumMap[instance.status]!,
      'verificationChannel':
          _$VerificationChannelEnumMap[instance.verificationChannel]!,
      'verificationExpiresAt': instance.verificationExpiresAt.toIso8601String(),
    };

const _$AccountStatusEnumMap = {
  AccountStatus.PENDING_VERIFICATION: 'PENDING_VERIFICATION',
  AccountStatus.ACTIVE: 'ACTIVE',
  AccountStatus.SUSPENDED: 'SUSPENDED',
  AccountStatus.BANNED: 'BANNED',
  AccountStatus.DELETED: 'DELETED',
  AccountStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$VerificationChannelEnumMap = {
  VerificationChannel.EMAIL: 'EMAIL',
  VerificationChannel.unknownDefaultOpenApi: 'unknown_default_open_api',
};
