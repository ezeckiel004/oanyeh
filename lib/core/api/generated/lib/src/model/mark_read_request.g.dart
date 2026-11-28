// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mark_read_request.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MarkReadRequestCWProxy {
  MarkReadRequest lastReadMessageId(String lastReadMessageId);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MarkReadRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MarkReadRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  MarkReadRequest call({String lastReadMessageId});
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMarkReadRequest.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMarkReadRequest.copyWith.fieldName(...)`
class _$MarkReadRequestCWProxyImpl implements _$MarkReadRequestCWProxy {
  const _$MarkReadRequestCWProxyImpl(this._value);

  final MarkReadRequest _value;

  @override
  MarkReadRequest lastReadMessageId(String lastReadMessageId) =>
      this(lastReadMessageId: lastReadMessageId);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MarkReadRequest(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MarkReadRequest(...).copyWith(id: 12, name: "My name")
  /// ````
  MarkReadRequest call({
    Object? lastReadMessageId = const $CopyWithPlaceholder(),
  }) {
    return MarkReadRequest(
      lastReadMessageId: lastReadMessageId == const $CopyWithPlaceholder()
          ? _value.lastReadMessageId
          // ignore: cast_nullable_to_non_nullable
          : lastReadMessageId as String,
    );
  }
}

extension $MarkReadRequestCopyWith on MarkReadRequest {
  /// Returns a callable class that can be used as follows: `instanceOfMarkReadRequest.copyWith(...)` or like so:`instanceOfMarkReadRequest.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MarkReadRequestCWProxy get copyWith => _$MarkReadRequestCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarkReadRequest _$MarkReadRequestFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MarkReadRequest', json, ($checkedConvert) {
      $checkKeys(json, requiredKeys: const ['lastReadMessageId']);
      final val = MarkReadRequest(
        lastReadMessageId: $checkedConvert(
          'lastReadMessageId',
          (v) => v as String,
        ),
      );
      return val;
    });

Map<String, dynamic> _$MarkReadRequestToJson(MarkReadRequest instance) =>
    <String, dynamic>{'lastReadMessageId': instance.lastReadMessageId};
