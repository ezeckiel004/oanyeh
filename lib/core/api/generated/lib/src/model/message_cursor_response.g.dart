// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_cursor_response.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MessageCursorResponseCWProxy {
  MessageCursorResponse items(List<MessageView> items);

  MessageCursorResponse nextCursor(String? nextCursor);

  MessageCursorResponse hasMore(bool hasMore);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MessageCursorResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MessageCursorResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  MessageCursorResponse call({
    List<MessageView> items,
    String? nextCursor,
    bool hasMore,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMessageCursorResponse.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMessageCursorResponse.copyWith.fieldName(...)`
class _$MessageCursorResponseCWProxyImpl
    implements _$MessageCursorResponseCWProxy {
  const _$MessageCursorResponseCWProxyImpl(this._value);

  final MessageCursorResponse _value;

  @override
  MessageCursorResponse items(List<MessageView> items) => this(items: items);

  @override
  MessageCursorResponse nextCursor(String? nextCursor) =>
      this(nextCursor: nextCursor);

  @override
  MessageCursorResponse hasMore(bool hasMore) => this(hasMore: hasMore);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MessageCursorResponse(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MessageCursorResponse(...).copyWith(id: 12, name: "My name")
  /// ````
  MessageCursorResponse call({
    Object? items = const $CopyWithPlaceholder(),
    Object? nextCursor = const $CopyWithPlaceholder(),
    Object? hasMore = const $CopyWithPlaceholder(),
  }) {
    return MessageCursorResponse(
      items: items == const $CopyWithPlaceholder()
          ? _value.items
          // ignore: cast_nullable_to_non_nullable
          : items as List<MessageView>,
      nextCursor: nextCursor == const $CopyWithPlaceholder()
          ? _value.nextCursor
          // ignore: cast_nullable_to_non_nullable
          : nextCursor as String?,
      hasMore: hasMore == const $CopyWithPlaceholder()
          ? _value.hasMore
          // ignore: cast_nullable_to_non_nullable
          : hasMore as bool,
    );
  }
}

extension $MessageCursorResponseCopyWith on MessageCursorResponse {
  /// Returns a callable class that can be used as follows: `instanceOfMessageCursorResponse.copyWith(...)` or like so:`instanceOfMessageCursorResponse.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MessageCursorResponseCWProxy get copyWith =>
      _$MessageCursorResponseCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageCursorResponse _$MessageCursorResponseFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('MessageCursorResponse', json, ($checkedConvert) {
  $checkKeys(json, requiredKeys: const ['items', 'hasMore']);
  final val = MessageCursorResponse(
    items: $checkedConvert(
      'items',
      (v) => (v as List<dynamic>)
          .map((e) => MessageView.fromJson(e as Map<String, dynamic>))
          .toList(),
    ),
    nextCursor: $checkedConvert('nextCursor', (v) => v as String?),
    hasMore: $checkedConvert('hasMore', (v) => v as bool),
  );
  return val;
});

Map<String, dynamic> _$MessageCursorResponseToJson(
  MessageCursorResponse instance,
) => <String, dynamic>{
  'items': instance.items.map((e) => e.toJson()).toList(),
  'nextCursor': ?instance.nextCursor,
  'hasMore': instance.hasMore,
};
