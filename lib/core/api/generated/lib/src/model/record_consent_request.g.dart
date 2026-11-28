// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'record_consent_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$RecordConsentRequestCWProxy {
  RecordConsentRequest consentType(ConsentType consentType);

  RecordConsentRequest policyVersion(String policyVersion);

  RecordConsentRequest granted(bool granted);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RecordConsentRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RecordConsentRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  RecordConsentRequest call({
    ConsentType consentType,
    String policyVersion,
    bool granted,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfRecordConsentRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfRecordConsentRequest.copyWith.fieldName(...)`
class _$RecordConsentRequestCWProxyImpl
    implements _$RecordConsentRequestCWProxy {
  const _$RecordConsentRequestCWProxyImpl(this._value);

  final RecordConsentRequest _value;

  @override
  RecordConsentRequest consentType(ConsentType consentType) =>
      this(consentType: consentType);

  @override
  RecordConsentRequest policyVersion(String policyVersion) =>
      this(policyVersion: policyVersion);

  @override
  RecordConsentRequest granted(bool granted) => this(granted: granted);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `RecordConsentRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// RecordConsentRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  RecordConsentRequest call({
    Object? consentType = const $CopyWithPlaceholder(),
    Object? policyVersion = const $CopyWithPlaceholder(),
    Object? granted = const $CopyWithPlaceholder(),
  }) {
    return RecordConsentRequest(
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
    );
  }
}

extension $RecordConsentRequestCopyWith on RecordConsentRequest {
  /// Returns a callable class that can be used as follows: `instanceOfRecordConsentRequest.copyWith(...)` or like so:`instanceOfRecordConsentRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$RecordConsentRequestCWProxy get copyWith =>
      _$RecordConsentRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecordConsentRequest _$RecordConsentRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('RecordConsentRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const ['consentType', 'policyVersion', 'granted'],
  );
  final val = RecordConsentRequest(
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
  );
  return val;
});

Map<String, dynamic> _$RecordConsentRequestToJson(
  RecordConsentRequest instance,
) => <String, dynamic>{
  'consentType': _$ConsentTypeEnumMap[instance.consentType]!,
  'policyVersion': instance.policyVersion,
  'granted': instance.granted,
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
