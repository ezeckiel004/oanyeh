import 'chat_message.dart';

/// Domain events received over `/realtime` Socket.IO channel.
sealed class ChatRealtimeEvent {
  const ChatRealtimeEvent();
}

/// Server event `system.connected`.
final class ChatConnectedRealtimeEvent extends ChatRealtimeEvent {
  const ChatConnectedRealtimeEvent({
    required this.userId,
    required this.serverTime,
  });

  final String userId;
  final DateTime serverTime;
}

/// Server event `system.error`.
final class ChatSystemErrorRealtimeEvent extends ChatRealtimeEvent {
  const ChatSystemErrorRealtimeEvent({
    required this.errorCode,
    required this.message,
    this.timestamp,
  });

  final String errorCode;
  final String message;
  final DateTime? timestamp;
}

/// Server event `chat.message_created`.
final class ChatMessageCreatedRealtimeEvent extends ChatRealtimeEvent {
  const ChatMessageCreatedRealtimeEvent({required this.message});

  final ChatMessage message;
}

/// Server event `chat.messages_read`.
final class ChatMessagesReadRealtimeEvent extends ChatRealtimeEvent {
  const ChatMessagesReadRealtimeEvent({
    required this.conversationId,
    required this.readerId,
    required this.lastReadMessageId,
    required this.readAt,
  });

  final String conversationId;
  final String readerId;
  final String lastReadMessageId;
  final DateTime readAt;
}

/// Server event `chat.typing`.
final class ChatTypingRealtimeEvent extends ChatRealtimeEvent {
  const ChatTypingRealtimeEvent({
    required this.conversationId,
    required this.userId,
    required this.isTyping,
  });

  final String conversationId;
  final String userId;
  final bool isTyping;
}

/// Server event `journey.status_changed` (`UNMATCHED` | `BLOCKED`).
final class ChatJourneyStatusChangedRealtimeEvent extends ChatRealtimeEvent {
  const ChatJourneyStatusChangedRealtimeEvent({
    required this.journeyId,
    required this.status,
    required this.changedAt,
  });

  final String journeyId;
  final String status;
  final DateTime changedAt;
}

/// Server event `matching.match_created` when a new match opens a conversation.
final class ChatMatchCreatedRealtimeEvent extends ChatRealtimeEvent {
  const ChatMatchCreatedRealtimeEvent({
    required this.matchId,
    required this.journeyId,
    required this.conversationId,
    required this.partnerUserId,
    required this.partnerDisplayName,
    this.matchedAt,
  });

  final String matchId;
  final String journeyId;
  final String conversationId;
  final String partnerUserId;
  final String partnerDisplayName;
  final DateTime? matchedAt;
}

/// Acknowledgement returned by `chat.send_message`.
class ChatSendAck {
  const ChatSendAck({
    required this.messageId,
    required this.clientMessageId,
    required this.createdAt,
    this.replyToMessageId,
    this.replyTo,
  });

  final String messageId;
  final String clientMessageId;
  final DateTime createdAt;
  final String? replyToMessageId;
  final ChatReplyPreview? replyTo;
}

/// Acknowledgement returned by `chat.join_conversation`.
class ChatJoinResult {
  const ChatJoinResult({
    required this.joined,
    this.errorCode,
  });

  final bool joined;
  final String? errorCode;
}
