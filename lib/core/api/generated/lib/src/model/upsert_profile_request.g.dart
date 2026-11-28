// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upsert_profile_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$UpsertProfileRequestCWProxy {
  UpsertProfileRequest displayName(String displayName);

  UpsertProfileRequest bio(String? bio);

  UpsertProfileRequest city(String? city);

  UpsertProfileRequest countryCode(String? countryCode);

  UpsertProfileRequest latitude(double? latitude);

  UpsertProfileRequest longitude(double? longitude);

  UpsertProfileRequest searchRadiusKm(int? searchRadiusKm);

  UpsertProfileRequest avatarUrl(String? avatarUrl);

  UpsertProfileRequest gender(Gender gender);

  UpsertProfileRequest seekingGenders(List<Gender>? seekingGenders);

  UpsertProfileRequest relationshipMode(RelationshipMode relationshipMode);

  UpsertProfileRequest faithPreference(FaithPreference faithPreference);

  UpsertProfileRequest intentions(List<String> intentions);

  UpsertProfileRequest values(List<String> values);

  UpsertProfileRequest ageRangeMin(int? ageRangeMin);

  UpsertProfileRequest ageRangeMax(int? ageRangeMax);

  UpsertProfileRequest isDiscoverable(bool? isDiscoverable);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UpsertProfileRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UpsertProfileRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  UpsertProfileRequest call({
    String displayName,
    String? bio,
    String? city,
    String? countryCode,
    double? latitude,
    double? longitude,
    int? searchRadiusKm,
    String? avatarUrl,
    Gender gender,
    List<Gender>? seekingGenders,
    RelationshipMode relationshipMode,
    FaithPreference faithPreference,
    List<String> intentions,
    List<String> values,
    int? ageRangeMin,
    int? ageRangeMax,
    bool? isDiscoverable,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfUpsertProfileRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfUpsertProfileRequest.copyWith.fieldName(...)`
class _$UpsertProfileRequestCWProxyImpl
    implements _$UpsertProfileRequestCWProxy {
  const _$UpsertProfileRequestCWProxyImpl(this._value);

  final UpsertProfileRequest _value;

  @override
  UpsertProfileRequest displayName(String displayName) =>
      this(displayName: displayName);

  @override
  UpsertProfileRequest bio(String? bio) => this(bio: bio);

  @override
  UpsertProfileRequest city(String? city) => this(city: city);

  @override
  UpsertProfileRequest countryCode(String? countryCode) =>
      this(countryCode: countryCode);

  @override
  UpsertProfileRequest latitude(double? latitude) => this(latitude: latitude);

  @override
  UpsertProfileRequest longitude(double? longitude) =>
      this(longitude: longitude);

  @override
  UpsertProfileRequest searchRadiusKm(int? searchRadiusKm) =>
      this(searchRadiusKm: searchRadiusKm);

  @override
  UpsertProfileRequest avatarUrl(String? avatarUrl) =>
      this(avatarUrl: avatarUrl);

  @override
  UpsertProfileRequest gender(Gender gender) => this(gender: gender);

  @override
  UpsertProfileRequest seekingGenders(List<Gender>? seekingGenders) =>
      this(seekingGenders: seekingGenders);

  @override
  UpsertProfileRequest relationshipMode(RelationshipMode relationshipMode) =>
      this(relationshipMode: relationshipMode);

  @override
  UpsertProfileRequest faithPreference(FaithPreference faithPreference) =>
      this(faithPreference: faithPreference);

  @override
  UpsertProfileRequest intentions(List<String> intentions) =>
      this(intentions: intentions);

  @override
  UpsertProfileRequest values(List<String> values) => this(values: values);

  @override
  UpsertProfileRequest ageRangeMin(int? ageRangeMin) =>
      this(ageRangeMin: ageRangeMin);

  @override
  UpsertProfileRequest ageRangeMax(int? ageRangeMax) =>
      this(ageRangeMax: ageRangeMax);

  @override
  UpsertProfileRequest isDiscoverable(bool? isDiscoverable) =>
      this(isDiscoverable: isDiscoverable);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `UpsertProfileRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// UpsertProfileRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  UpsertProfileRequest call({
    Object? displayName = const $CopyWithPlaceholder(),
    Object? bio = const $CopyWithPlaceholder(),
    Object? city = const $CopyWithPlaceholder(),
    Object? countryCode = const $CopyWithPlaceholder(),
    Object? latitude = const $CopyWithPlaceholder(),
    Object? longitude = const $CopyWithPlaceholder(),
    Object? searchRadiusKm = const $CopyWithPlaceholder(),
    Object? avatarUrl = const $CopyWithPlaceholder(),
    Object? gender = const $CopyWithPlaceholder(),
    Object? seekingGenders = const $CopyWithPlaceholder(),
    Object? relationshipMode = const $CopyWithPlaceholder(),
    Object? faithPreference = const $CopyWithPlaceholder(),
    Object? intentions = const $CopyWithPlaceholder(),
    Object? values = const $CopyWithPlaceholder(),
    Object? ageRangeMin = const $CopyWithPlaceholder(),
    Object? ageRangeMax = const $CopyWithPlaceholder(),
    Object? isDiscoverable = const $CopyWithPlaceholder(),
  }) {
    return UpsertProfileRequest(
      displayName: displayName == const $CopyWithPlaceholder()
          ? _value.displayName
          // ignore: cast_nullable_to_non_nullable
          : displayName as String,
      bio: bio == const $CopyWithPlaceholder()
          ? _value.bio
          // ignore: cast_nullable_to_non_nullable
          : bio as String?,
      city: city == const $CopyWithPlaceholder()
          ? _value.city
          // ignore: cast_nullable_to_non_nullable
          : city as String?,
      countryCode: countryCode == const $CopyWithPlaceholder()
          ? _value.countryCode
          // ignore: cast_nullable_to_non_nullable
          : countryCode as String?,
      latitude: latitude == const $CopyWithPlaceholder()
          ? _value.latitude
          // ignore: cast_nullable_to_non_nullable
          : latitude as double?,
      longitude: longitude == const $CopyWithPlaceholder()
          ? _value.longitude
          // ignore: cast_nullable_to_non_nullable
          : longitude as double?,
      searchRadiusKm: searchRadiusKm == const $CopyWithPlaceholder()
          ? _value.searchRadiusKm
          // ignore: cast_nullable_to_non_nullable
          : searchRadiusKm as int?,
      avatarUrl: avatarUrl == const $CopyWithPlaceholder()
          ? _value.avatarUrl
          // ignore: cast_nullable_to_non_nullable
          : avatarUrl as String?,
      gender: gender == const $CopyWithPlaceholder()
          ? _value.gender
          // ignore: cast_nullable_to_non_nullable
          : gender as Gender,
      seekingGenders: seekingGenders == const $CopyWithPlaceholder()
          ? _value.seekingGenders
          // ignore: cast_nullable_to_non_nullable
          : seekingGenders as List<Gender>?,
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
      ageRangeMin: ageRangeMin == const $CopyWithPlaceholder()
          ? _value.ageRangeMin
          // ignore: cast_nullable_to_non_nullable
          : ageRangeMin as int?,
      ageRangeMax: ageRangeMax == const $CopyWithPlaceholder()
          ? _value.ageRangeMax
          // ignore: cast_nullable_to_non_nullable
          : ageRangeMax as int?,
      isDiscoverable: isDiscoverable == const $CopyWithPlaceholder()
          ? _value.isDiscoverable
          // ignore: cast_nullable_to_non_nullable
          : isDiscoverable as bool?,
    );
  }
}

extension $UpsertProfileRequestCopyWith on UpsertProfileRequest {
  /// Returns a callable class that can be used as follows: `instanceOfUpsertProfileRequest.copyWith(...)` or like so:`instanceOfUpsertProfileRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$UpsertProfileRequestCWProxy get copyWith =>
      _$UpsertProfileRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpsertProfileRequest _$UpsertProfileRequestFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('UpsertProfileRequest', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'displayName',
      'gender',
      'relationshipMode',
      'faithPreference',
      'intentions',
      'values',
    ],
  );
  final val = UpsertProfileRequest(
    displayName: $checkedConvert('displayName', (v) => v as String),
    bio: $checkedConvert('bio', (v) => v as String?),
    city: $checkedConvert('city', (v) => v as String?),
    countryCode: $checkedConvert('countryCode', (v) => v as String? ?? 'FR'),
    latitude: $checkedConvert('latitude', (v) => (v as num?)?.toDouble()),
    longitude: $checkedConvert('longitude', (v) => (v as num?)?.toDouble()),
    searchRadiusKm: $checkedConvert(
      'searchRadiusKm',
      (v) => (v as num?)?.toInt(),
    ),
    avatarUrl: $checkedConvert('avatarUrl', (v) => v as String?),
    gender: $checkedConvert(
      'gender',
      (v) => $enumDecode(
        _$GenderEnumMap,
        v,
        unknownValue: Gender.unknownDefaultOpenApi,
      ),
    ),
    seekingGenders: $checkedConvert(
      'seekingGenders',
      (v) => (v as List<dynamic>?)
          ?.map(
            (e) => $enumDecode(
              _$GenderEnumMap,
              e,
              unknownValue: Gender.unknownDefaultOpenApi,
            ),
          )
          .toList(),
    ),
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
    ageRangeMin: $checkedConvert(
      'ageRangeMin',
      (v) => (v as num?)?.toInt() ?? 18,
    ),
    ageRangeMax: $checkedConvert(
      'ageRangeMax',
      (v) => (v as num?)?.toInt() ?? 99,
    ),
    isDiscoverable: $checkedConvert(
      'isDiscoverable',
      (v) => v as bool? ?? true,
    ),
  );
  return val;
});

Map<String, dynamic> _$UpsertProfileRequestToJson(
  UpsertProfileRequest instance,
) => <String, dynamic>{
  'displayName': instance.displayName,
  'bio': ?instance.bio,
  'city': ?instance.city,
  'countryCode': ?instance.countryCode,
  'latitude': ?instance.latitude,
  'longitude': ?instance.longitude,
  'searchRadiusKm': ?instance.searchRadiusKm,
  'avatarUrl': ?instance.avatarUrl,
  'gender': _$GenderEnumMap[instance.gender]!,
  'seekingGenders': ?instance.seekingGenders
      ?.map((e) => _$GenderEnumMap[e]!)
      .toList(),
  'relationshipMode': _$RelationshipModeEnumMap[instance.relationshipMode]!,
  'faithPreference': _$FaithPreferenceEnumMap[instance.faithPreference]!,
  'intentions': instance.intentions,
  'values': instance.values,
  'ageRangeMin': ?instance.ageRangeMin,
  'ageRangeMax': ?instance.ageRangeMax,
  'isDiscoverable': ?instance.isDiscoverable,
};

const _$GenderEnumMap = {
  Gender.WOMAN: 'WOMAN',
  Gender.MAN: 'MAN',
  Gender.NON_BINARY: 'NON_BINARY',
  Gender.PREFER_NOT_TO_SAY: 'PREFER_NOT_TO_SAY',
  Gender.unknownDefaultOpenApi: 'unknown_default_open_api',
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
