// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_partner_profile_summary.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$PublicPartnerProfileSummaryCWProxy {
  PublicPartnerProfileSummary userId(String userId);

  PublicPartnerProfileSummary displayName(String displayName);

  PublicPartnerProfileSummary age(int age);

  PublicPartnerProfileSummary city(String? city);

  PublicPartnerProfileSummary countryCode(String countryCode);

  PublicPartnerProfileSummary distanceKm(int? distanceKm);

  PublicPartnerProfileSummary bio(String? bio);

  PublicPartnerProfileSummary avatarUrl(String? avatarUrl);

  PublicPartnerProfileSummary relationshipMode(
    RelationshipMode relationshipMode,
  );

  PublicPartnerProfileSummary faithPreference(FaithPreference faithPreference);

  PublicPartnerProfileSummary intentions(List<String> intentions);

  PublicPartnerProfileSummary values(List<String> values);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PublicPartnerProfileSummary(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PublicPartnerProfileSummary(...).copyWith(id: 12, name: "My name")
  /// ````
  PublicPartnerProfileSummary call({
    String userId,
    String displayName,
    int age,
    String? city,
    String countryCode,
    int? distanceKm,
    String? bio,
    String? avatarUrl,
    RelationshipMode relationshipMode,
    FaithPreference faithPreference,
    List<String> intentions,
    List<String> values,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfPublicPartnerProfileSummary.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfPublicPartnerProfileSummary.copyWith.fieldName(...)`
class _$PublicPartnerProfileSummaryCWProxyImpl
    implements _$PublicPartnerProfileSummaryCWProxy {
  const _$PublicPartnerProfileSummaryCWProxyImpl(this._value);

  final PublicPartnerProfileSummary _value;

  @override
  PublicPartnerProfileSummary userId(String userId) => this(userId: userId);

  @override
  PublicPartnerProfileSummary displayName(String displayName) =>
      this(displayName: displayName);

  @override
  PublicPartnerProfileSummary age(int age) => this(age: age);

  @override
  PublicPartnerProfileSummary city(String? city) => this(city: city);

  @override
  PublicPartnerProfileSummary countryCode(String countryCode) =>
      this(countryCode: countryCode);

  @override
  PublicPartnerProfileSummary distanceKm(int? distanceKm) =>
      this(distanceKm: distanceKm);

  @override
  PublicPartnerProfileSummary bio(String? bio) => this(bio: bio);

  @override
  PublicPartnerProfileSummary avatarUrl(String? avatarUrl) =>
      this(avatarUrl: avatarUrl);

  @override
  PublicPartnerProfileSummary relationshipMode(
    RelationshipMode relationshipMode,
  ) => this(relationshipMode: relationshipMode);

  @override
  PublicPartnerProfileSummary faithPreference(
    FaithPreference faithPreference,
  ) => this(faithPreference: faithPreference);

  @override
  PublicPartnerProfileSummary intentions(List<String> intentions) =>
      this(intentions: intentions);

  @override
  PublicPartnerProfileSummary values(List<String> values) =>
      this(values: values);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `PublicPartnerProfileSummary(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// PublicPartnerProfileSummary(...).copyWith(id: 12, name: "My name")
  /// ````
  PublicPartnerProfileSummary call({
    Object? userId = const $CopyWithPlaceholder(),
    Object? displayName = const $CopyWithPlaceholder(),
    Object? age = const $CopyWithPlaceholder(),
    Object? city = const $CopyWithPlaceholder(),
    Object? countryCode = const $CopyWithPlaceholder(),
    Object? distanceKm = const $CopyWithPlaceholder(),
    Object? bio = const $CopyWithPlaceholder(),
    Object? avatarUrl = const $CopyWithPlaceholder(),
    Object? relationshipMode = const $CopyWithPlaceholder(),
    Object? faithPreference = const $CopyWithPlaceholder(),
    Object? intentions = const $CopyWithPlaceholder(),
    Object? values = const $CopyWithPlaceholder(),
  }) {
    return PublicPartnerProfileSummary(
      userId: userId == const $CopyWithPlaceholder()
          ? _value.userId
          // ignore: cast_nullable_to_non_nullable
          : userId as String,
      displayName: displayName == const $CopyWithPlaceholder()
          ? _value.displayName
          // ignore: cast_nullable_to_non_nullable
          : displayName as String,
      age: age == const $CopyWithPlaceholder()
          ? _value.age
          // ignore: cast_nullable_to_non_nullable
          : age as int,
      city: city == const $CopyWithPlaceholder()
          ? _value.city
          // ignore: cast_nullable_to_non_nullable
          : city as String?,
      countryCode: countryCode == const $CopyWithPlaceholder()
          ? _value.countryCode
          // ignore: cast_nullable_to_non_nullable
          : countryCode as String,
      distanceKm: distanceKm == const $CopyWithPlaceholder()
          ? _value.distanceKm
          // ignore: cast_nullable_to_non_nullable
          : distanceKm as int?,
      bio: bio == const $CopyWithPlaceholder()
          ? _value.bio
          // ignore: cast_nullable_to_non_nullable
          : bio as String?,
      avatarUrl: avatarUrl == const $CopyWithPlaceholder()
          ? _value.avatarUrl
          // ignore: cast_nullable_to_non_nullable
          : avatarUrl as String?,
      relationshipMode: relationshipMode == const $CopyWithPlaceholder()
          ? _value.relationshipMode
          // ignore: cast_nullable_to_non_nullable
          : relationshipMode as RelationshipMode,
      faithPreference: faithPreference == const $CopyWithPlaceholder()
          ? _value.faithPreference
          // ignore: cast_nullable_to_non_nullable
          : faithPreference as FaithPreference,
      intentions: intentions == const $CopyWithPlaceholder()
          ? _value.intentions
          // ignore: cast_nullable_to_non_nullable
          : intentions as List<String>,
      values: values == const $CopyWithPlaceholder()
          ? _value.values
          // ignore: cast_nullable_to_non_nullable
          : values as List<String>,
    );
  }
}

extension $PublicPartnerProfileSummaryCopyWith on PublicPartnerProfileSummary {
  /// Returns a callable class that can be used as follows: `instanceOfPublicPartnerProfileSummary.copyWith(...)` or like so:`instanceOfPublicPartnerProfileSummary.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$PublicPartnerProfileSummaryCWProxy get copyWith =>
      _$PublicPartnerProfileSummaryCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicPartnerProfileSummary _$PublicPartnerProfileSummaryFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('PublicPartnerProfileSummary', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'userId',
      'displayName',
      'age',
      'countryCode',
      'relationshipMode',
      'faithPreference',
      'intentions',
      'values',
    ],
  );
  final val = PublicPartnerProfileSummary(
    userId: $checkedConvert('userId', (v) => v as String),
    displayName: $checkedConvert('displayName', (v) => v as String),
    age: $checkedConvert('age', (v) => (v as num).toInt()),
    city: $checkedConvert('city', (v) => v as String?),
    countryCode: $checkedConvert('countryCode', (v) => v as String),
    distanceKm: $checkedConvert('distanceKm', (v) => (v as num?)?.toInt()),
    bio: $checkedConvert('bio', (v) => v as String?),
    avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
    relationshipMode: $checkedConvert(
      'relationshipMode',
      (v) => $enumDecode(
        _$RelationshipModeEnumMap,
        v,
        unknownValue: RelationshipMode.unknownDefaultOpenApi,
      ),
    ),
    faithPreference: $checkedConvert(
      'faithPreference',
      (v) => $enumDecode(
        _$FaithPreferenceEnumMap,
        v,
        unknownValue: FaithPreference.unknownDefaultOpenApi,
      ),
    ),
    intentions: $checkedConvert(
      'intentions',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
    values: $checkedConvert(
      'values',
      (v) => (v as List<dynamic>).map((e) => e as String).toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$PublicPartnerProfileSummaryToJson(
  PublicPartnerProfileSummary instance,
) => <String, dynamic>{
  'userId': instance.userId,
  'displayName': instance.displayName,
  'age': instance.age,
  'city': ?instance.city,
  'countryCode': instance.countryCode,
  'distanceKm': ?instance.distanceKm,
  'bio': ?instance.bio,
  'avatarUrl': ?instance.avatarUrl,
  'relationshipMode': _$RelationshipModeEnumMap[instance.relationshipMode]!,
  'faithPreference': _$FaithPreferenceEnumMap[instance.faithPreference]!,
  'intentions': instance.intentions,
  'values': instance.values,
};

const _$RelationshipModeEnumMap = {
  RelationshipMode.DATING: 'DATING',
  RelationshipMode.FRIENDSHIP: 'FRIENDSHIP',
  RelationshipMode.BOTH: 'BOTH',
  RelationshipMode.unknownDefaultOpenApi: 'unknown_default_open_api',
};

const _$FaithPreferenceEnumMap = {
  FaithPreference.WITH_FAITH: 'WITH_FAITH',
  FaithPreference.WITHOUT_FAITH: 'WITHOUT_FAITH',
  FaithPreference.unknownDefaultOpenApi: 'unknown_default_open_api',
};
