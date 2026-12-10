import 'chat_enums.dart';

/// Pure domain chat message entity supporting optimistic & idempotent delivery.
class ChatMessage {
  const ChatMessage({
    required this.messageId,
    required this.conversationId,
    required this.senderId,
    required this.body,
    required this.createdAt,
    this.senderType = MessageSenderType.user,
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

  ChatMessage copyWith({
    String? messageId,
    String? conversationId,
    String? senderId,
    MessageSenderType? senderType,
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
        body,
        createdAt,
        readAt,
        clientMessageId,
        deliveryStatus,
      );
}
