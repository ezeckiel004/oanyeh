// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation_list_item_view.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$ConversationListItemViewCWProxy {
  ConversationListItemView conversationId(String conversationId);

  ConversationListItemView matchId(String matchId);

  ConversationListItemView isReadOnly(bool isReadOnly);

  ConversationListItemView unreadCount(int unreadCount);

  ConversationListItemView lastMessage(MessageView? lastMessage);

  ConversationListItemView lastMessageAt(DateTime? lastMessageAt);

  ConversationListItemView partner(PublicPartnerProfileSummary partner);

  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ConversationListItemView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ConversationListItemView(...).copyWith(id: 12, name: "My name")
  /// ````
  ConversationListItemView call({
    String conversationId,
    String matchId,
    bool isReadOnly,
    int unreadCount,
    MessageView? lastMessage,
    DateTime? lastMessageAt,
    PublicPartnerProfileSummary partner,
  });
}

/// Proxy class for `copyWith` functionality. This is a callable class and can be used as follows: `instanceOfConversationListItemView.copyWith(...)`. Additionally contains functions for specific fields e.g. `instanceOfConversationListItemView.copyWith.fieldName(...)`
class _$ConversationListItemViewCWProxyImpl
    implements _$ConversationListItemViewCWProxy {
  const _$ConversationListItemViewCWProxyImpl(this._value);

  final ConversationListItemView _value;

  @override
  ConversationListItemView conversationId(String conversationId) =>
      this(conversationId: conversationId);

  @override
  ConversationListItemView matchId(String matchId) => this(matchId: matchId);

  @override
  ConversationListItemView isReadOnly(bool isReadOnly) =>
      this(isReadOnly: isReadOnly);

  @override
  ConversationListItemView unreadCount(int unreadCount) =>
      this(unreadCount: unreadCount);

  @override
  ConversationListItemView lastMessage(MessageView? lastMessage) =>
      this(lastMessage: lastMessage);

  @override
  ConversationListItemView lastMessageAt(DateTime? lastMessageAt) =>
      this(lastMessageAt: lastMessageAt);

  @override
  ConversationListItemView partner(PublicPartnerProfileSummary partner) =>
      this(partner: partner);

  @override
  /// This function **does support** nullification of nullable fields. All `null` values passed to `non-nullable` fields will be ignored. You can also use `ConversationListItemView(...).copyWith.fieldName(...)` to override fields one at a time with nullification support.
  ///
  /// Usage
  /// ```dart
  /// ConversationListItemView(...).copyWith(id: 12, name: "My name")
  /// ````
  ConversationListItemView call({
    Object? conversationId = const $CopyWithPlaceholder(),
    Object? matchId = const $CopyWithPlaceholder(),
    Object? isReadOnly = const $CopyWithPlaceholder(),
    Object? unreadCount = const $CopyWithPlaceholder(),
    Object? lastMessage = const $CopyWithPlaceholder(),
    Object? lastMessageAt = const $CopyWithPlaceholder(),
    Object? partner = const $CopyWithPlaceholder(),
  }) {
    return ConversationListItemView(
      conversationId: conversationId == const $CopyWithPlaceholder()
          ? _value.conversationId
          // ignore: cast_nullable_to_non_nullable
          : conversationId as String,
      matchId: matchId == const $CopyWithPlaceholder()
          ? _value.matchId
          // ignore: cast_nullable_to_non_nullable
          : matchId as String,
      isReadOnly: isReadOnly == const $CopyWithPlaceholder()
          ? _value.isReadOnly
          // ignore: cast_nullable_to_non_nullable
          : isReadOnly as bool,
      unreadCount: unreadCount == const $CopyWithPlaceholder()
          ? _value.unreadCount
          // ignore: cast_nullable_to_non_nullable
          : unreadCount as int,
      lastMessage: lastMessage == const $CopyWithPlaceholder()
          ? _value.lastMessage
          // ignore: cast_nullable_to_non_nullable
          : lastMessage as MessageView?,
      lastMessageAt: lastMessageAt == const $CopyWithPlaceholder()
          ? _value.lastMessageAt
          // ignore: cast_nullable_to_non_nullable
          : lastMessageAt as DateTime?,
      partner: partner == const $CopyWithPlaceholder()
          ? _value.partner
          // ignore: cast_nullable_to_non_nullable
          : partner as PublicPartnerProfileSummary,
    );
  }
}

extension $ConversationListItemViewCopyWith on ConversationListItemView {
  /// Returns a callable class that can be used as follows: `instanceOfConversationListItemView.copyWith(...)` or like so:`instanceOfConversationListItemView.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$ConversationListItemViewCWProxy get copyWith =>
      _$ConversationListItemViewCWProxyImpl(this);
}

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConversationListItemView _$ConversationListItemViewFromJson(
  Map<String, dynamic> json,
) => $checkedCreate('ConversationListItemView', json, ($checkedConvert) {
  $checkKeys(
    json,
    requiredKeys: const [
      'conversationId',
      'matchId',
      'isReadOnly',
      'unreadCount',
      'partner',
    ],
  );
  final val = ConversationListItemView(
    conversationId: $checkedConvert('conversationId', (v) => v as String),
    matchId: $checkedConvert('matchId', (v) => v as String),
    isReadOnly: $checkedConvert('isReadOnly', (v) => v as bool),
    unreadCount: $checkedConvert('unreadCount', (v) => (v as num).toInt()),
    lastMessage: $checkedConvert(
      'lastMessage',
      (v) => v == null ? null : MessageView.fromJson(v as Map<String, dynamic>),
    ),
    lastMessageAt: $checkedConvert(
      'lastMessageAt',
      (v) => v == null ? null : DateTime.parse(v as String),
    ),
    partner: $checkedConvert(
      'partner',
      (v) => PublicPartnerProfileSummary.fromJson(v as Map<String, dynamic>),
    ),
  );
  return val;
});

Map<String, dynamic> _$ConversationListItemViewToJson(
  ConversationListItemView instance,
) => <String, dynamic>{
  'conversationId': instance.conversationId,
  'matchId': instance.matchId,
  'isReadOnly': instance.isReadOnly,
  'unreadCount': instance.unreadCount,
  'lastMessage': ?instance.lastMessage?.toJson(),
  'lastMessageAt': ?instance.lastMessageAt?.toIso8601String(),
  'partner': instance.partner.toJson(),
};
