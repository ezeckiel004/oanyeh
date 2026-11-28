// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'block_user_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$BlockUserRequestCWProxy {
  BlockUserRequest blockedUserId(String blockedUserId);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BlockUserRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BlockUserRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  BlockUserRequest call({String blockedUserId});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfBlockUserRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfBlockUserRequest.copyWith.fieldName(...)`
class _$BlockUserRequestCWProxyImpl implements _$BlockUserRequestCWProxy {
  const _$BlockUserRequestCWProxyImpl(this._value);

  final BlockUserRequest _value;

  @override
  BlockUserRequest blockedUserId(String blockedUserId) =>
      this(blockedUserId: blockedUserId);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `BlockUserRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// BlockUserRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  BlockUserRequest call({
    Object? blockedUserId = const $CopyWithPlaceholder(),
  }) {
    return BlockUserRequest(
      blockedUserId: blockedUserId == const $CopyWithPlaceholder()
          ? _value.blockedUserId
          // ignore: cast_nullable_to_non_nullable
          : blockedUserId as String,
    );
  }
}

extension $BlockUserRequestCopyWith on BlockUserRequest {
  /// Returns a callable class that can be used as follows: `instanceOfBlockUserRequest.copyWith(...)` or like so:`instanceOfBlockUserRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$BlockUserRequestCWProxy get copyWith => _$BlockUserRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BlockUserRequest _$BlockUserRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('BlockUserRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['blockedUserId']);
      final val = BlockUserRequest(
        blockedUserId: $checkedConvert('blockedUserId', (v) => v as String),
      );
      return val;
    });

Map<String, dynamic> _$BlockUserRequestToJson(BlockUserRequest instance) =>
    <String, dynamic>{'blockedUserId': instance.blockedUserId};
