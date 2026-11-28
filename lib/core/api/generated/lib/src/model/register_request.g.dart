// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RegisterRequestCWProxy {
  RegisterRequest email(String email);

  RegisterRequest phoneE164(String? phoneE164);

  RegisterRequest password(String password);

  RegisterRequest birthDate(DateTime birthDate);

  RegisterRequest acceptedTermsVersion(String acceptedTermsVersion);

  RegisterRequest acceptedPrivacyVersion(String acceptedPrivacyVersion);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RegisterRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RegisterRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  RegisterRequest call({
    String email,
    String? phoneE164,
    String password,
    DateTime birthDate,
    String acceptedTermsVersion,
    String acceptedPrivacyVersion,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfRegisterRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfRegisterRequest.copyWith.fieldName(...)`
class _$RegisterRequestCWProxyImpl implements _$RegisterRequestCWProxy {
  const _$RegisterRequestCWProxyImpl(this._value);

  final RegisterRequest _value;

  @override
  RegisterRequest email(String email) => this(email: email);

  @override
  RegisterRequest phoneE164(String? phoneE164) => this(phoneE164: phoneE164);

  @override
  RegisterRequest password(String password) => this(password: password);

  @override
  RegisterRequest birthDate(DateTime birthDate) => this(birthDate: birthDate);

  @override
  RegisterRequest acceptedTermsVersion(String acceptedTermsVersion) =>
      this(acceptedTermsVersion: acceptedTermsVersion);

  @override
  RegisterRequest acceptedPrivacyVersion(String acceptedPrivacyVersion) =>
      this(acceptedPrivacyVersion: acceptedPrivacyVersion);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RegisterRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RegisterRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  RegisterRequest call({
    Object? email = const $CopyWithPlaceholder(),
    Object? phoneE164 = const $CopyWithPlaceholder(),
    Object? password = const $CopyWithPlaceholder(),
    Object? birthDate = const $CopyWithPlaceholder(),
    Object? acceptedTermsVersion = const $CopyWithPlaceholder(),
    Object? acceptedPrivacyVersion = const $CopyWithPlaceholder(),
  }) {
    return RegisterRequest(
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String,
      phoneE164: phoneE164 == const $CopyWithPlaceholder()
          ? _value.phoneE164
          // ignore: cast_nullable_to_non_nullable
          : phoneE164 as String?,
      password: password == const $CopyWithPlaceholder()
          ? _value.password
          // ignore: cast_nullable_to_non_nullable
          : password as String,
      birthDate: birthDate == const $CopyWithPlaceholder()
          ? _value.birthDate
          // ignore: cast_nullable_to_non_nullable
          : birthDate as DateTime,
      acceptedTermsVersion: acceptedTermsVersion == const $CopyWithPlaceholder()
          ? _value.acceptedTermsVersion
          // ignore: cast_nullable_to_non_nullable
          : acceptedTermsVersion as String,
      acceptedPrivacyVersion:
          acceptedPrivacyVersion == const $CopyWithPlaceholder()
          ? _value.acceptedPrivacyVersion
          // ignore: cast_nullable_to_non_nullable
          : acceptedPrivacyVersion as String,
    );
  }
}

extension $RegisterRequestCopyWith on RegisterRequest {
  /// Returns a callable class that can be used as follows: `instanceOfRegisterRequest.copyWith(...)` or like so:`instanceOfRegisterRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RegisterRequestCWProxy get copyWith => _$RegisterRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegisterRequest _$RegisterRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('RegisterRequest', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'email',
          'password',
          'birthDate',
          'acceptedTermsVersion',
          'acceptedPrivacyVersion',
        ],
      );
      final val = RegisterRequest(
        email: $checkedConvert('email', (v) => v as String),
        phoneE164: $checkedConvert('phoneE164', (v) => v as String?),
        password: $checkedConvert('password', (v) => v as String),
        birthDate: $checkedConvert(
          'birthDate',
          (v) => DateTime.parse(v as String),
        ),
        acceptedTermsVersion: $checkedConvert(
          'acceptedTermsVersion',
          (v) => v as String,
        ),
        acceptedPrivacyVersion: $checkedConvert(
          'acceptedPrivacyVersion',
          (v) => v as String,
        ),
      );
      return val;
    });

Map<String, dynamic> _$RegisterRequestToJson(RegisterRequest instance) =>
    <String, dynamic>{
      'email': instance.email,
      'phoneE164': ?instance.phoneE164,
      'password': instance.password,
      'birthDate': instance.birthDate.toIso8601String(),
      'acceptedTermsVersion': instance.acceptedTermsVersion,
      'acceptedPrivacyVersion': instance.acceptedPrivacyVersion,
    };
