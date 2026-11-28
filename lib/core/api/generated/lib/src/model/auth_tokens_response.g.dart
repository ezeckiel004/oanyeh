// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_tokens_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$AuthTokensResponseCWProxy {
  AuthTokensResponse accessToken(String accessToken);

  AuthTokensResponse refreshToken(String refreshToken);

  AuthTokensResponse expiresInSeconds(int expiresInSeconds);

  AuthTokensResponse user(AuthUserView user);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthTokensResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthTokensResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthTokensResponse call({
    String accessToken,
    String refreshToken,
    int expiresInSeconds,
    AuthUserView user,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfAuthTokensResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfAuthTokensResponse.copyWith.fieldName(...)`
class _$AuthTokensResponseCWProxyImpl implements _$AuthTokensResponseCWProxy {
  const _$AuthTokensResponseCWProxyImpl(this._value);

  final AuthTokensResponse _value;

  @override
  AuthTokensResponse accessToken(String accessToken) =>
      this(accessToken: accessToken);

  @override
  AuthTokensResponse refreshToken(String refreshToken) =>
      this(refreshToken: refreshToken);

  @override
  AuthTokensResponse expiresInSeconds(int expiresInSeconds) =>
      this(expiresInSeconds: expiresInSeconds);

  @override
  AuthTokensResponse user(AuthUserView user) => this(user: user);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `AuthTokensResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// AuthTokensResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  AuthTokensResponse call({
    Object? accessToken = const $CopyWithPlaceholder(),
    Object? refreshToken = const $CopyWithPlaceholder(),
    Object? expiresInSeconds = const $CopyWithPlaceholder(),
    Object? user = const $CopyWithPlaceholder(),
  }) {
    return AuthTokensResponse(
      accessToken: accessToken == const $CopyWithPlaceholder()
          ? _value.accessToken
          // ignore: cast_nullable_to_non_nullable
          : accessToken as String,
      refreshToken: refreshToken == const $CopyWithPlaceholder()
          ? _value.refreshToken
          // ignore: cast_nullable_to_non_nullable
          : refreshToken as String,
      expiresInSeconds: expiresInSeconds == const $CopyWithPlaceholder()
          ? _value.expiresInSeconds
          // ignore: cast_nullable_to_non_nullable
          : expiresInSeconds as int,
      user: user == const $CopyWithPlaceholder()
          ? _value.user
          // ignore: cast_nullable_to_non_nullable
          : user as AuthUserView,
    );
  }
}

extension $AuthTokensResponseCopyWith on AuthTokensResponse {
  /// Returns a callable class that can be used as follows: `instanceOfAuthTokensResponse.copyWith(...)` or like so:`instanceOfAuthTokensResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$AuthTokensResponseCWProxy get copyWith =>
      _$AuthTokensResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthTokensResponse _$AuthTokensResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('AuthTokensResponse', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'accessToken',
          'refreshToken',
          'expiresInSeconds',
          'user',
        ],
      );
      final val = AuthTokensResponse(
        accessToken: $checkedConvert('accessToken', (v) => v as String),
        refreshToken: $checkedConvert('refreshToken', (v) => v as String),
        expiresInSeconds: $checkedConvert(
          'expiresInSeconds',
          (v) => (v as num).toInt(),
        ),
        user: $checkedConvert(
          'user',
          (v) => AuthUserView.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$AuthTokensResponseToJson(AuthTokensResponse instance) =>
    <String, dynamic>{
      'accessToken': instance.accessToken,
      'refreshToken': instance.refreshToken,
      'expiresInSeconds': instance.expiresInSeconds,
      'user': instance.user.toJson(),
    };
