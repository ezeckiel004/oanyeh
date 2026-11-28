// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AuthUserViewCWProxy {
  AuthUserView id(String id);

  AuthUserView email(String email);

  AuthUserView role(AccountRole role);

  AuthUserView status(AccountStatus status);

  AuthUserView emailVerified(bool emailVerified);

  AuthUserView phoneVerified(bool phoneVerified);

  AuthUserView hasCompletedProfile(bool hasCompletedProfile);

  AuthUserView createdAt(DateTime createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthUserView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthUserView(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthUserView call({
    String id,
    String email,
    AccountRole role,
    AccountStatus status,
    bool emailVerified,
    bool phoneVerified,
    bool hasCompletedProfile,
    DateTime createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAuthUserView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAuthUserView.copyWith.fieldName(...)`
class _$AuthUserViewCWProxyImpl implements _$AuthUserViewCWProxy {
  const _$AuthUserViewCWProxyImpl(this._value);

  final AuthUserView _value;

  @override
  AuthUserView id(String id) => this(id: id);

  @override
  AuthUserView email(String email) => this(email: email);

  @override
  AuthUserView role(AccountRole role) => this(role: role);

  @override
  AuthUserView status(AccountStatus status) => this(status: status);

  @override
  AuthUserView emailVerified(bool emailVerified) =>
      this(emailVerified: emailVerified);

  @override
  AuthUserView phoneVerified(bool phoneVerified) =>
      this(phoneVerified: phoneVerified);

  @override
  AuthUserView hasCompletedProfile(bool hasCompletedProfile) =>
      this(hasCompletedProfile: hasCompletedProfile);

  @override
  AuthUserView createdAt(DateTime createdAt) => this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthUserView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthUserView(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthUserView call({
    Object? id = const $CopyWithPlaceholder(),
    Object? email = const $CopyWithPlaceholder(),
    Object? role = const $CopyWithPlaceholder(),
    Object? status = const $CopyWithPlaceholder(),
    Object? emailVerified = const $CopyWithPlaceholder(),
    Object? phoneVerified = const $CopyWithPlaceholder(),
    Object? hasCompletedProfile = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return AuthUserView(
      id: id == const $CopyWithPlaceholder()
          ? _value.id
          // ignore: cast_nullable_to_non_nullable
          : id as String,
      email: email == const $CopyWithPlaceholder()
          ? _value.email
          // ignore: cast_nullable_to_non_nullable
          : email as String,
      role: role == const $CopyWithPlaceholder()
          ? _value.role
          // ignore: cast_nullable_to_non_nullable
          : role as AccountRole,
      status: status == const $CopyWithPlaceholder()
          ? _value.status
          // ignore: cast_nullable_to_non_nullable
          : status as AccountStatus,
      emailVerified: emailVerified == const $CopyWithPlaceholder()
          ? _value.emailVerified
          // ignore: cast_nullable_to_non_nullable
          : emailVerified as bool,
      phoneVerified: phoneVerified == const $CopyWithPlaceholder()
          ? _value.phoneVerified
          // ignore: cast_nullable_to_non_nullable
          : phoneVerified as bool,
      hasCompletedProfile: hasCompletedProfile == const $CopyWithPlaceholder()
          ? _value.hasCompletedProfile
          // ignore: cast_nullable_to_non_nullable
          : hasCompletedProfile as bool,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $AuthUserViewCopyWith on AuthUserView {
  /// Returns a callable class that can be used as follows: `instanceOfAuthUserView.copyWith(...)` or like so:`instanceOfAuthUserView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AuthUserViewCWProxy get copyWith => _$AuthUserViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUserView _$AuthUserViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AuthUserView', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'id',
          'email',
          'role',
          'status',
          'emailVerified',
          'phoneVerified',
          'hasCompletedProfile',
          'createdAt',
        ],
      );
      final val = AuthUserView(
        id: $checkedConvert('id', (v) => v as String),
        email: $checkedConvert('email', (v) => v as String),
        role: $checkedConvert(
          'role',
          (v) => $enumDecode(
            _$AccountRoleEnumMap,
            v,
            unknownValue: AccountRole.unknownDefaultOpenApi,
          ),
        ),
        status: $checkedConvert(
          'status',
          (v) => $enumDecode(
            _$AccountStatusEnumMap,
            v,
            unknownValue: AccountStatus.unknownDefaultOpenApi,
          ),
        ),
        emailVerified: $checkedConvert('emailVerified', (v) => v as bool),
        phoneVerified: $checkedConvert('phoneVerified', (v) => v as bool),
        hasCompletedProfile: $checkedConvert(
          'hasCompletedProfile',
          (v) => v as bool,
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AuthUserViewToJson(AuthUserView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'email': instance.email,
      'role': _$AccountRoleEnumMap[instance.role]!,
      'status': _$AccountStatusEnumMap[instance.status]!,
      'emailVerified': instance.emailVerified,
      'phoneVerified': instance.phoneVerified,
      'hasCompletedProfile': instance.hasCompletedProfile,
      'createdAt': instance.createdAt.toIso8601String(),
    };

const _$AccountRoleEnumMap = {
  AccountRole.USER: 'USER',
  AccountRole.MODERATOR: 'MODERATOR',
  AccountRole.ADMIN: 'ADMIN',
  AccountRole.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$AccountStatusEnumMap = {
  AccountStatus.PENDING_VERIFICATION: 'PENDING_VERIFICATION',
  AccountStatus.ACTIVE: 'ACTIVE',
  AccountStatus.SUSPENDED: 'SUSPENDED',
  AccountStatus.BANNED: 'BANNED',
  AccountStatus.DELETED: 'DELETED',
  AccountStatus.unknownDefaultOpenApi: 'unknown_default_open_api',
};
