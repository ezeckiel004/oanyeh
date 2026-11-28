// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MessageViewCWProxy {
  MessageView messageId(String messageId);

  MessageView conversationId(String conversationId);

  MessageView senderId(String senderId);

  MessageView body(String body);

  MessageView readAt(DateTime? readAt);

  MessageView createdAt(DateTime createdAt);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MessageView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MessageView(...).copyWith(id: 12, name: "My name")
  /// ````
  MessageView call({
    String messageId,
    String conversationId,
    String senderId,
    String body,
    DateTime? readAt,
    DateTime createdAt,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfMessageView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfMessageView.copyWith.fieldName(...)`
class _$MessageViewCWProxyImpl implements _$MessageViewCWProxy {
  const _$MessageViewCWProxyImpl(this._value);

  final MessageView _value;

  @override
  MessageView messageId(String messageId) => this(messageId: messageId);

  @override
  MessageView conversationId(String conversationId) =>
      this(conversationId: conversationId);

  @override
  MessageView senderId(String senderId) => this(senderId: senderId);

  @override
  MessageView body(String body) => this(body: body);

  @override
  MessageView readAt(DateTime? readAt) => this(readAt: readAt);

  @override
  MessageView createdAt(DateTime createdAt) => this(createdAt: createdAt);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `MessageView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// MessageView(...).copyWith(id: 12, name: "My name")
  /// ````
  MessageView call({
    Object? messageId = const $CopyWithPlaceholder(),
    Object? conversationId = const $CopyWithPlaceholder(),
    Object? senderId = const $CopyWithPlaceholder(),
    Object? body = const $CopyWithPlaceholder(),
    Object? readAt = const $CopyWithPlaceholder(),
    Object? createdAt = const $CopyWithPlaceholder(),
  }) {
    return MessageView(
      messageId: messageId == const $CopyWithPlaceholder()
          ? _value.messageId
          // ignore: cast_nullable_to_non_nullable
          : messageId as String,
      conversationId: conversationId == const $CopyWithPlaceholder()
          ? _value.conversationId
          // ignore: cast_nullable_to_non_nullable
          : conversationId as String,
      senderId: senderId == const $CopyWithPlaceholder()
          ? _value.senderId
          // ignore: cast_nullable_to_non_nullable
          : senderId as String,
      body: body == const $CopyWithPlaceholder()
          ? _value.body
          // ignore: cast_nullable_to_non_nullable
          : body as String,
      readAt: readAt == const $CopyWithPlaceholder()
          ? _value.readAt
          // ignore: cast_nullable_to_non_nullable
          : readAt as DateTime?,
      createdAt: createdAt == const $CopyWithPlaceholder()
          ? _value.createdAt
          // ignore: cast_nullable_to_non_nullable
          : createdAt as DateTime,
    );
  }
}

extension $MessageViewCopyWith on MessageView {
  /// Returns a callable class that can be used as follows: `instanceOfMessageView.copyWith(...)` or like so:`instanceOfMessageView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MessageViewCWProxy get copyWith => _$MessageViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageView _$MessageViewFromJson(Map<String, dynamic> json) =>
    $checkedCreate('MessageView', json, ($checkedConvert) {
      $checkKeys(
        json,
        requiredKeys: const [
          'messageId',
          'conversationId',
          'senderId',
          'body',
          'createdAt',
        ],
      );
      final val = MessageView(
        messageId: $checkedConvert('messageId', (v) => v as String),
        conversationId: $checkedConvert('conversationId', (v) => v as String),
        senderId: $checkedConvert('senderId', (v) => v as String),
        body: $checkedConvert('body', (v) => v as String),
        readAt: $checkedConvert(
          'readAt',
          (v) => v == null ? null : DateTime.parse(v as String),
        ),
        createdAt: $checkedConvert(
          'createdAt',
          (v) => DateTime.parse(v as String),
        ),
      );
      return val;
    });

Map<String, dynamic> _$MessageViewToJson(MessageView instance) =>
    <String, dynamic>{
      'messageId': instance.messageId,
      'conversationId': instance.conversationId,
      'senderId': instance.senderId,
      'body': instance.body,
      'readAt': ?instance.readAt?.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
    };
