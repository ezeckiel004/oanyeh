// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journey_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$JourneyListResponseCWProxy {
  JourneyListResponse items(List<JourneyListItemView> items);

  JourneyListResponse pagination(PagePaginationMeta pagination);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JourneyListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JourneyListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  JourneyListResponse call({
    List<JourneyListItemView> items,
    PagePaginationMeta pagination,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfJourneyListResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfJourneyListResponse.copyWith.fieldName(...)`
class _$JourneyListResponseCWProxyImpl implements _$JourneyListResponseCWProxy {
  const _$JourneyListResponseCWProxyImpl(this._value);

  final JourneyListResponse _value;

  @override
  JourneyListResponse items(List<JourneyListItemView> items) =>
      this(items: items);

  @override
  JourneyListResponse pagination(PagePaginationMeta pagination) =>
      this(pagination: pagination);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `JourneyListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// JourneyListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  JourneyListResponse call({
    Object? items = const $CopyWithPlaceholder(),
    Object? pagination = const $CopyWithPlaceholder(),
  }) {
    return JourneyListResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<JourneyListItemView>,
      pagination: pagination == const $CopyWithPlaceholder()
          ? _value.pagination
          // ignore: cast_nullable_to_non_nullable
          : pagination as PagePaginationMeta,
    );
  }
}

extension $JourneyListResponseCopyWith on JourneyListResponse {
  /// Returns a callable class that can be used as follows: `instanceOfJourneyListResponse.copyWith(...)` or like so:`instanceOfJourneyListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$JourneyListResponseCWProxy get copyWith =>
      _$JourneyListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

JourneyListResponse _$JourneyListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('JourneyListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items', 'pagination']);
      final val = JourneyListResponse(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map(
                (e) => JourneyListItemView.fromJson(e as Map<String, dynamic>),
              )
              .toList(),
        ),
        pagination: $checkedConvert(
          'pagination',
          (v) => PagePaginationMeta.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$JourneyListResponseToJson(
  JourneyListResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'pagination': instance.pagination.toJson(),
};
