// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_consent_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UserConsentViewCWProxy {
  UserConsentView consentType(ConsentType consentType);

  UserConsentView policyVersion(String policyVersion);

  UserConsentView granted(bool granted);

  UserConsentView grantedAt(DateTime grantedAt);

  UserConsentView revokedAt(DateTime? revokedAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserConsentView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserConsentView(...).copyWith(id: 12, name: "My name")
  /// ````
  UserConsentView call({
    ConsentType consentType,
    String policyVersion,
    bool granted,
    DateTime grantedAt,
    DateTime? revokedAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUserConsentView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUserConsentView.copyWith.fieldName(...)`
class _$UserConsentViewCWProxyImpl implements _$UserConsentViewCWProxy {
  const _$UserConsentViewCWProxyImpl(this._value);

  final UserConsentView _value;

  @override
  UserConsentView consentType(ConsentType consentType) =>
      this(consentType: consentType);

  @override
  UserConsentView policyVersion(String policyVersion) =>
      this(policyVersion: policyVersion);

  @override
  UserConsentView granted(bool granted) => this(granted: granted);

  @override
  UserConsentView grantedAt(DateTime grantedAt) => this(grantedAt: grantedAt);

  @override
  UserConsentView revokedAt(DateTime? revokedAt) => this(revokedAt: revokedAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UserConsentView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UserConsentView(...).copyWith(id: 12, name: "My name")
  /// ````
  UserConsentView call({
    Object? consentType = const $CopyWithPlaceholder(),
    Object? policyVersion = const $CopyWithPlaceholder(),
    Object? granted = const $CopyWithPlaceholder(),
    Object? grantedAt = const $CopyWithPlaceholder(),
    Object? revokedAt = const $CopyWithPlaceholder(),
  }) {
    return UserConsentView(
      consentType: consentType == const $CopyWithPlaceholder()
          ? _value.consentType
          // ignore: cast_nullable_to_non_nullable
          : consentType as ConsentType,
      policyVersion: policyVersion == const $CopyWithPlaceholder()
          ? _value.policyVersion
          // ignore: cast_nullable_to_non_nullable
          : policyVersion as String,
      granted: granted == const $CopyWithPlaceholder()
          ? _value.granted
          // ignore: cast_nullable_to_non_nullable
          : granted as bool,
      grantedAt: grantedAt == const $CopyWithPlaceholder()
          ? _value.grantedAt
          // ignore: cast_nullable_to_non_nullable
          : grantedAt as DateTime,
      revokedAt: revokedAt == const $CopyWithPlaceholder()
          ? _value.revokedAt
          // ignore: cast_nullable_to_non_nullable
          : revokedAt as DateTime?,
    );
  }
}

extension $UserConsentViewCopyWith on UserConsentView {
  /// Returns a callable class that can be used as follows: `instanceOfUserConsentView.copyWith(...)` or like so:`instanceOfUserConsentView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UserConsentViewCWProxy get copyWith => _$UserConsentViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserConsentView _$UserConsentViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('UserConsentView', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'consentType',
          'policyVersion',
          'granted',
          'grantedAt',
        ],
      );
      final val = UserConsentView(
        consentType: $checkedConvert(
          'consentType',
          (v) => $enumDecode(
            _$ConsentTypeEnumMap,
            v,
            unknownValue: ConsentType.unknownDefaultOpenApi,
          ),
        ),
        policyVersion: $checkedConvert('policyVersion', (v) => v as String),
        granted: $checkedConvert('granted', (v) => v as bool),
        grantedAt: $checkedConvert(
          'grantedAt',
          (v) => DateTime.parse(v as String),
        ),
        revokedAt: $checkedConvert(
          'revokedAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$UserConsentViewToJson(UserConsentView instance) =>
    <String, dynamic>{
      'consentType': _$ConsentTypeEnumMap[instance.consentType]!,
      'policyVersion': instance.policyVersion,
      'granted': instance.granted,
      'grantedAt': instance.grantedAt.toIso8601String(),
      'revokedAt': ?instance.revokedAt?.toIso8601String(),
    };

const _$ConsentTypeEnumMap = {
  ConsentType.TERMS_OF_SERVICE: 'TERMS_OF_SERVICE',
  ConsentType.PRIVACY_POLICY: 'PRIVACY_POLICY',
  ConsentType.AGE_DECLARATION_18_PLUS: 'AGE_DECLARATION_18_PLUS',
  ConsentType.SENSITIVE_DATA_FAITH_AND_VALUES:
      'SENSITIVE_DATA_FAITH_AND_VALUES',
  ConsentType.AI_SUMMARY_PROCESSING: 'AI_SUMMARY_PROCESSING',
  ConsentType.unknownDefaultOpenApi: 'unknown_default_open_api',
};
