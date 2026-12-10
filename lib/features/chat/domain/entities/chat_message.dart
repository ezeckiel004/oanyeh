import 'chat_enums.dart';

/// Compact quoted preview of a tagged message (WhatsApp-style reply).
class ChatReplyPreview {
  const ChatReplyPreview({
    required this.messageId,
    required this.senderId,
    required this.senderType,
    required this.body,
    required this.createdAt,
  });

  final String messageId;
  final String senderId;
  final MessageSenderType senderType;
  final String body;
  final DateTime createdAt;

  bool get isAiCompanion =>
      senderType == MessageSenderType.aiCompanion ||
      senderId == ChatMessage.aiCompanionSentinelId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ChatReplyPreview &&
            other.messageId == messageId &&
            other.senderId == senderId &&
            other.senderType == senderType &&
            other.body == body &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode =>
      Object.hash(messageId, senderId, senderType, body, createdAt);
}

/// Pure domain chat message entity supporting optimistic & idempotent delivery.
class ChatMessage {
  const ChatMessage({
    required this.messageId,
    required this.conversationId,
    required this.senderId,
    required this.body,
    required this.createdAt,
    this.senderType = MessageSenderType.user,
    this.replyToMessageId,
    this.replyTo,
    this.readAt,
    this.clientMessageId,
    this.deliveryStatus = ChatDeliveryStatus.sent,
  });

  static const String aiCompanionSentinelId =
      '00000000-0000-0000-0000-000000000000';

  final String messageId;
  final String conversationId;
  final String senderId;
  final MessageSenderType senderType;
  final String? replyToMessageId;
  final ChatReplyPreview? replyTo;
  final String body;
  final DateTime createdAt;
  final DateTime? readAt;
  final String? clientMessageId;
  final ChatDeliveryStatus deliveryStatus;

  bool get isPending => deliveryStatus == ChatDeliveryStatus.sending;
  bool get isFailed => deliveryStatus == ChatDeliveryStatus.failed;
  bool get isRead => readAt != null;
  bool get isAiCompanion =>
      senderType == MessageSenderType.aiCompanion ||
      senderId == aiCompanionSentinelId;

  ChatReplyPreview toReplyPreview() {
    return ChatReplyPreview(
      messageId: messageId,
      senderId: senderId,
      senderType: senderType,
      body: body,
      createdAt: createdAt,
    );
  }

  ChatMessage copyWith({
    String? messageId,
    String? conversationId,
    String? senderId,
    MessageSenderType? senderType,
    String? replyToMessageId,
    bool clearReplyToMessageId = false,
    ChatReplyPreview? replyTo,
    bool clearReplyTo = false,
    String? body,
    DateTime? createdAt,
    DateTime? readAt,
    bool clearReadAt = false,
    String? clientMessageId,
    bool clearClientMessageId = false,
    ChatDeliveryStatus? deliveryStatus,
  }) {
    return ChatMessage(
      messageId: messageId ?? this.messageId,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      senderType: senderType ?? this.senderType,
      replyToMessageId: clearReplyToMessageId
          ? null
          : (replyToMessageId ?? this.replyToMessageId),
      replyTo: clearReplyTo ? null : (replyTo ?? this.replyTo),
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
      readAt: clearReadAt ? null : (readAt ?? this.readAt),
      clientMessageId: clearClientMessageId
          ? null
          : (clientMessageId ?? this.clientMessageId),
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ChatMessage &&
            other.messageId == messageId &&
            other.conversationId == conversationId &&
            other.senderId == senderId &&
            other.senderType == senderType &&
            other.replyToMessageId == replyToMessageId &&
            other.replyTo == replyTo &&
            other.body == body &&
            other.createdAt == createdAt &&
            other.readAt == readAt &&
            other.clientMessageId == clientMessageId &&
            other.deliveryStatus == deliveryStatus;
  }

  @override
  int get hashCode => Object.hash(
        messageId,
        conversationId,
        senderId,
        senderType,
        replyToMessageId,
        replyTo,
        body,
        createdAt,
        readAt,
        clientMessageId,
        deliveryStatus,
      );
}
