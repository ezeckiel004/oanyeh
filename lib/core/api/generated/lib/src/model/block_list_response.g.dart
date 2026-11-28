// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'block_list_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BlockListResponseCWProxy {
  BlockListResponse items(List<BlockItemView> items);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BlockListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BlockListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  BlockListResponse call({List<BlockItemView> items});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfBlockListResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfBlockListResponse.copyWith.fieldName(...)`
class _$BlockListResponseCWProxyImpl implements _$BlockListResponseCWProxy {
  const _$BlockListResponseCWProxyImpl(this._value);

  final BlockListResponse _value;

  @override
  BlockListResponse items(List<BlockItemView> items) => this(items: items);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BlockListResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BlockListResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  BlockListResponse call({Object? items = const $CopyWithPlaceholder()}) {
    return BlockListResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<BlockItemView>,
    );
  }
}

extension $BlockListResponseCopyWith on BlockListResponse {
  /// Returns a callable class that can be used as follows: `instanceOfBlockListResponse.copyWith(...)` or like so:`instanceOfBlockListResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BlockListResponseCWProxy get copyWith =>
      _$BlockListResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BlockListResponse _$BlockListResponseFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BlockListResponse', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['items']);
      final val = BlockListResponse(
        items: $checkedConvert(
          'items',
          (v) => (v as List<dynamic>)
              .map((e) => BlockItemView.fromJson(e as Map<String, dynamic>))
              .toList(),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BlockListResponseToJson(BlockListResponse instance) =>
    <String, dynamic>{'items': instance.items.map((e) => e.toJson()).toList()};
