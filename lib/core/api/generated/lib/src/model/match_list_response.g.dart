// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MatchListResponseCWProxy {
  MatchListResponse items(List<MatchItemView> items);

  MatchListResponse pagination(PagePaginationMeta pagination);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MatchListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MatchListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  MatchListResponse call({
    List<MatchItemView> items,
    PagePaginationMeta pagination,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMatchListResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMatchListResponse.copyWith.fieldName(...)`
class _$MatchListResponseCWProxyImpl implements _$MatchListResponseCWProxy {
  const _$MatchListResponseCWProxyImpl(this._value);

  final MatchListResponse _value;

  @override
  MatchListResponse items(List<MatchItemView> items) => this(items: items);

  @override
  MatchListResponse pagination(PagePaginationMeta pagination) =>
      this(pagination: pagination);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MatchListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MatchListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  MatchListResponse call({
    Object? items = const $CopyWithPlaceholder(),
    Object? pagination = const $CopyWithPlaceholder(),
  }) {
    return MatchListResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<MatchItemView>,
      pagination: pagination == const $CopyWithPlaceholder()
          ? _value.pagination
          // ignore: cast_nullable_to_non_nullable
          : pagination as PagePaginationMeta,
    );
  }
}

extension $MatchListResponseCopyWith on MatchListResponse {
  /// Returns a callable class that can be used as follows: `instanceOfMatchListResponse.copyWith(...)` or like so:`instanceOfMatchListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MatchListResponseCWProxy get copyWith =>
      _$MatchListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MatchListResponse _$MatchListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MatchListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items', 'pagination']);
      final val = MatchListResponse(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => MatchItemView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
        pagination: $checkedConvert(
          'pagination',
          (v) => PagePaginationMeta.fromJson(v as Map<String, dynamic>),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MatchListResponseToJson(MatchListResponse instance) =>
    <String, dynamic>{
      'items': instance.items.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };
