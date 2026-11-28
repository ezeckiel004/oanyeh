// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'block_item_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BlockItemViewCWProxy {
  BlockItemView blockedUserId(String blockedUserId);

  BlockItemView displayName(String displayName);

  BlockItemView createdAt(DateTime createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BlockItemView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BlockItemView(...).copyWith(id: 12, name: "My name")
  /// ````
  BlockItemView call({
    String blockedUserId,
    String displayName,
    DateTime createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfBlockItemView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfBlockItemView.copyWith.fieldName(...)`
class _$BlockItemViewCWProxyImpl implements _$BlockItemViewCWProxy {
  const _$BlockItemViewCWProxyImpl(this._value);

  final BlockItemView _value;

  @override
  BlockItemView blockedUserId(String blockedUserId) =>
      this(blockedUserId: blockedUserId);

  @override
  BlockItemView displayName(String displayName) =>
      this(displayName: displayName);

  @override
  BlockItemView createdAt(DateTime createdAt) => this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BlockItemView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BlockItemView(...).copyWith(id: 12, name: "My name")
  /// ````
  BlockItemView call({
    Object? blockedUserId = const $CopyWithPlaceholder(),
    Object? displayName = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return BlockItemView(
      blockedUserId: blockedUserId == const $CopyWithPlaceholder()
          ? _value.blockedUserId
          // ignore: cast_nullable_to_non_nullable
          : blockedUserId as String,
      displayName: displayName == const $CopyWithPlaceholder()
          ? _value.displayName
          // ignore: cast_nullable_to_non_nullable
          : displayName as String,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $BlockItemViewCopyWith on BlockItemView {
  /// Returns a callable class that can be used as follows: `instanceOfBlockItemView.copyWith(...)` or like so:`instanceOfBlockItemView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BlockItemViewCWProxy get copyWith => _$BlockItemViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BlockItemView _$BlockItemViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BlockItemView', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const ['blockedUserId', 'displayName', 'createdAt'],
      );
      final val = BlockItemView(
        blockedUserId: $checkedConvert('blockedUserId', (v) => v as String),
        displayName: $checkedConvert('displayName', (v) => v as String),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$BlockItemViewToJson(BlockItemView instance) =>
    <String, dynamic>{
      'blockedUserId': instance.blockedUserId,
      'displayName': instance.displayName,
      'createdAt': instance.createdAt.toIso8601String(),
    };
