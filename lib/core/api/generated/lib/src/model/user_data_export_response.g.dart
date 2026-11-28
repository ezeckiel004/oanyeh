// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_data_export_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserDataExportResponseCWProxy {
  UserDataExportResponse exportedAt(DateTime exportedAt);

  UserDataExportResponse account(AuthUserView account);

  UserDataExportResponse profile(MyProfileResponse profile);

  UserDataExportResponse consents(List<UserConsentView> consents);

  UserDataExportResponse ownAnswers(List<ExportedOwnAnswerView> ownAnswers);

  UserDataExportResponse ownMessages(List<ExportedOwnMessageView> ownMessages);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserDataExportResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserDataExportResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  UserDataExportResponse call({
    DateTime exportedAt,
    AuthUserView account,
    MyProfileResponse profile,
    List<UserConsentView> consents,
    List<ExportedOwnAnswerView> ownAnswers,
    List<ExportedOwnMessageView> ownMessages,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUserDataExportResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUserDataExportResponse.copyWith.fieldName(...)`
class _$UserDataExportResponseCWProxyImpl
    implements _$UserDataExportResponseCWProxy {
  const _$UserDataExportResponseCWProxyImpl(this._value);

  final UserDataExportResponse _value;

  @override
  UserDataExportResponse exportedAt(DateTime exportedAt) =>
      this(exportedAt: exportedAt);

  @override
  UserDataExportResponse account(AuthUserView account) =>
      this(account: account);

  @override
  UserDataExportResponse profile(MyProfileResponse profile) =>
      this(profile: profile);

  @override
  UserDataExportResponse consents(List<UserConsentView> consents) =>
      this(consents: consents);

  @override
  UserDataExportResponse ownAnswers(List<ExportedOwnAnswerView> ownAnswers) =>
      this(ownAnswers: ownAnswers);

  @override
  UserDataExportResponse ownMessages(
    List<ExportedOwnMessageView> ownMessages,
  ) => this(ownMessages: ownMessages);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserDataExportResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserDataExportResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  UserDataExportResponse call({
    Object? exportedAt = const $CopyWithPlaceholder(),
    Object? account = const $CopyWithPlaceholder(),
    Object? profile = const $CopyWithPlaceholder(),
    Object? consents = const $CopyWithPlaceholder(),
    Object? ownAnswers = const $CopyWithPlaceholder(),
    Object? ownMessages = const $CopyWithPlaceholder(),
  }) {
    return UserDataExportResponse(
      exportedAt: exportedAt == const $CopyWithPlaceholder()
          ? _value.exportedAt
          // ignore: cast_nullable_to_non_nullable
          : exportedAt as DateTime,
      account: account == const $CopyWithPlaceholder()
          ? _value.account
          // ignore: cast_nullable_to_non_nullable
          : account as AuthUserView,
      profile: profile == const $CopyWithPlaceholder()
          ? _value.profile
          // ignore: cast_nullable_to_non_nullable
          : profile as MyProfileResponse,
      consents: consents == const $CopyWithPlaceholder()
          ? _value.consents
          // ignore: cast_nullable_to_non_nullable
          : consents as List<UserConsentView>,
      ownAnswers: ownAnswers == const $CopyWithPlaceholder()
          ? _value.ownAnswers
          // ignore: cast_nullable_to_non_nullable
          : ownAnswers as List<ExportedOwnAnswerView>,
      ownMessages: ownMessages == const $CopyWithPlaceholder()
          ? _value.ownMessages
          // ignore: cast_nullable_to_non_nullable
          : ownMessages as List<ExportedOwnMessageView>,
    );
  }
}

extension $UserDataExportResponseCopyWith on UserDataExportResponse {
  /// Returns a callable class that can be used as follows: `instanceOfUserDataExportResponse.copyWith(...)` or like so:`instanceOfUserDataExportResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserDataExportResponseCWProxy get copyWith =>
      _$UserDataExportResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserDataExportResponse _$UserDataExportResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UserDataExportResponse', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'exportedAt',
      'account',
      'profile',
      'consents',
      'ownAnswers',
      'ownMessages',
    ],
  );
  final val = UserDataExportResponse(
    exportedAt: $checkedConvert(
      'exportedAt',
      (v) => DateTime.parse(v as String),
    ),
    account: $checkedConvert(
      'account',
      (v) => AuthUserView.fromJson(v as Map<String, dynamic>),
    ),
    profile: $checkedConvert(
      'profile',
      (v) => MyProfileResponse.fromJson(v as Map<String, dynamic>),
    ),
    consents: $checkedConvert(
      'consents',
      (v) => (v as List<dynamic>)
          .map((e) => UserConsentView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    ownAnswers: $checkedConvert(
      'ownAnswers',
      (v) => (v as List<dynamic>)
          .map((e) => ExportedOwnAnswerView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    ownMessages: $checkedConvert(
      'ownMessages',
      (v) => (v as List<dynamic>)
          .map(
            (e) => ExportedOwnMessageView.fromJson(e as Map<String, dynamic>),
          )
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$UserDataExportResponseToJson(
  UserDataExportResponse instance,
) => <String, dynamic>{
  'exportedAt': instance.exportedAt.toIso8601String(),
  'account': instance.account.toJson(),
  'profile': instance.profile.toJson(),
  'consents': instance.consents.map((e) => e.toJson()).toList(),
  'ownAnswers': instance.ownAnswers.map((e) => e.toJson()).toList(),
  'ownMessages': instance.ownMessages.map((e) => e.toJson()).toList(),
};
