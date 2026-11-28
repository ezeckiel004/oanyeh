// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'consent_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ConsentListResponseCWProxy {
  ConsentListResponse items(List<UserConsentView> items);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ConsentListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ConsentListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ConsentListResponse call({List<UserConsentView> items});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfConsentListResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfConsentListResponse.copyWith.fieldName(...)`
class _$ConsentListResponseCWProxyImpl implements _$ConsentListResponseCWProxy {
  const _$ConsentListResponseCWProxyImpl(this._value);

  final ConsentListResponse _value;

  @override
  ConsentListResponse items(List<UserConsentView> items) => this(items: items);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ConsentListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ConsentListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  ConsentListResponse call({Object? items = const $CopyWithPlaceholder()}) {
    return ConsentListResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<UserConsentView>,
    );
  }
}

extension $ConsentListResponseCopyWith on ConsentListResponse {
  /// Returns a callable class that can be used as follows: `instanceOfConsentListResponse.copyWith(...)` or like so:`instanceOfConsentListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ConsentListResponseCWProxy get copyWith =>
      _$ConsentListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConsentListResponse _$ConsentListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('ConsentListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = ConsentListResponse(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => UserConsentView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$ConsentListResponseToJson(
  ConsentListResponse instance,
) => <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
