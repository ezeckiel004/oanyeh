import 'chat_enums.dart';

/// Pure domain chat message entity supporting optimistic & idempotent delivery.
class ChatMessage {
  const ChatMessage({
    required this.messageId,
    required this.conversationId,
    required this.senderId,
    required this.body,
    required this.createdAt,
    this.readAt,
    this.clientMessageId,
    this.deliveryStatus = ChatDeliveryStatus.sent,
  });

  final String messageId;
  final String conversationId;
  final String senderId;
  final String body;
  final DateTime createdAt;
  final DateTime? readAt;
  final String? clientMessageId;
  final ChatDeliveryStatus deliveryStatus;

  bool get isPending => deliveryStatus == ChatDeliveryStatus.sending;
  bool get isFailed => deliveryStatus == ChatDeliveryStatus.failed;
  bool get isRead => readAt != null;

  ChatMessage copyWith({
    String? messageId,
    String? conversationId,
    String? senderId,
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
        body,
        createdAt,
        readAt,
        clientMessageId,
        deliveryStatus,
      );
}
