import '../entities/chat_enums.dart';
import '../entities/chat_realtime_events.dart';

/// Abstract realtime transport contract wrapping `/realtime` Socket.IO events.
abstract interface class ChatRealtimeRepository {
  ChatConnectionStatus get connectionStatus;

  Stream<ChatConnectionStatus> get connectionStatusStream;

  Stream<ChatRealtimeEvent> get eventsStream;

  Future<void> connect();

  Future<ChatJoinResult> joinConversation(String conversationId);

  Future<void> leaveConversation(String conversationId);

  Future<ChatSendAck> sendMessage({
    required String conversationId,
    required String clientMessageId,
    required String body,
    String? replyToMessageId,
  });

  void sendTyping({
    required String conversationId,
    required bool isTyping,
  });

  void markRead({
    required String conversationId,
    required String lastReadMessageId,
  });

  void disconnect();
}
