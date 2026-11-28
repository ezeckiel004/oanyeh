// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_reference_data_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ProfileReferenceDataResponseCWProxy {
  ProfileReferenceDataResponse values(List<ReferenceItem> values);

  ProfileReferenceDataResponse intentions(List<ReferenceItem> intentions);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProfileReferenceDataResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProfileReferenceDataResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ProfileReferenceDataResponse call({
    List<ReferenceItem> values,
    List<ReferenceItem> intentions,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfProfileReferenceDataResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfProfileReferenceDataResponse.copyWith.fieldName(...)`
class _$ProfileReferenceDataResponseCWProxyImpl
    implements _$ProfileReferenceDataResponseCWProxy {
  const _$ProfileReferenceDataResponseCWProxyImpl(this._value);

  final ProfileReferenceDataResponse _value;

  @override
  ProfileReferenceDataResponse values(List<ReferenceItem> values) =>
      this(values: values);

  @override
  ProfileReferenceDataResponse intentions(List<ReferenceItem> intentions) =>
      this(intentions: intentions);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ProfileReferenceDataResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ProfileReferenceDataResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ProfileReferenceDataResponse call({
    Object? values = const $CopyWithPlaceholder(),
    Object? intentions = const $CopyWithPlaceholder(),
  }) {
    return ProfileReferenceDataResponse(
      values: values == const $CopyWithPlaceholder()
          ? _value.values
          // ignore: cast_nullable_to_non_nullable
          : values as List<ReferenceItem>,
      intentions: intentions == const $CopyWithPlaceholder()
          ? _value.intentions
          // ignore: cast_nullable_to_non_nullable
          : intentions as List<ReferenceItem>,
    );
  }
}

extension $ProfileReferenceDataResponseCopyWith
    on ProfileReferenceDataResponse {
  /// Returns a callable class that can be used as follows: `instanceOfProfileReferenceDataResponse.copyWith(...)` or like so:`instanceOfProfileReferenceDataResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ProfileReferenceDataResponseCWProxy get copyWith =>
      _$ProfileReferenceDataResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileReferenceDataResponse _$ProfileReferenceDataResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ProfileReferenceDataResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['values', 'intentions']);
  final val = ProfileReferenceDataResponse(
    values: $checkedConvert(
      'values',
      (v) => (v as List<dynamic>)
          .map((e) => ReferenceItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    intentions: $checkedConvert(
      'intentions',
      (v) => (v as List<dynamic>)
          .map((e) => ReferenceItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
  );
  return val;
});

Map<String, dynamic> _$ProfileReferenceDataResponseToJson(
  ProfileReferenceDataResponse instance,
) => <String, dynamic>{
  'values': instance.values.map((e) => e.toJson()).toList(),
  'intentions': instance.intentions.map((e) => e.toJson()).toList(),
};
