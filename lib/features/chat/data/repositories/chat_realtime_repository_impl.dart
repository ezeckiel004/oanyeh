import '../../domain/entities/chat_enums.dart';
import '../../domain/entities/chat_realtime_events.dart';
import '../../domain/repositories/chat_realtime_repository.dart';
import '../datasources/chat_realtime_datasource.dart';

/// Concrete [ChatRealtimeRepository] backed by [ChatRealtimeDataSource].
class ChatRealtimeRepositoryImpl implements ChatRealtimeRepository {
  ChatRealtimeRepositoryImpl({required this.realtimeDataSource});

  final ChatRealtimeDataSource realtimeDataSource;

  @override
  ChatConnectionStatus get connectionStatus =>
      realtimeDataSource.connectionStatus;

  @override
  Stream<ChatConnectionStatus> get connectionStatusStream =>
      realtimeDataSource.connectionStatusStream;

  @override
  Stream<ChatRealtimeEvent> get eventsStream => realtimeDataSource.eventsStream;

  @override
  Future<void> connect() => realtimeDataSource.connect();

  @override
  Future<ChatJoinResult> joinConversation(String conversationId) =>
      realtimeDataSource.joinConversation(conversationId);

  @override
  Future<void> leaveConversation(String conversationId) =>
      realtimeDataSource.leaveConversation(conversationId);

  @override
  Future<ChatSendAck> sendMessage({
    required String conversationId,
    required String clientMessageId,
    required String body,
    String? replyToMessageId,
  }) =>
      realtimeDataSource.sendMessage(
        conversationId: conversationId,
        clientMessageId: clientMessageId,
        body: body,
        replyToMessageId: replyToMessageId,
      );

  @override
  void sendTyping({
    required String conversationId,
    required bool isTyping,
  }) =>
      realtimeDataSource.sendTyping(
        conversationId: conversationId,
        isTyping: isTyping,
      );

  @override
  void markRead({
    required String conversationId,
    required String lastReadMessageId,
  }) =>
      realtimeDataSource.markRead(
        conversationId: conversationId,
        lastReadMessageId: lastReadMessageId,
      );

  @override
  void disconnect() => realtimeDataSource.disconnect();
}
