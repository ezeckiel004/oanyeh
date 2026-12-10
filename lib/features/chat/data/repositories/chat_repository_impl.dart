import '../../domain/entities/chat_enums.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/conversation_item.dart';
import '../../domain/repositories/chat_repository.dart';
import '../datasources/chat_remote_datasource.dart';
import '../mappers/chat_mapper.dart';

/// Concrete [ChatRepository] backed by [ChatRemoteDataSource].
class ChatRepositoryImpl implements ChatRepository {
  ChatRepositoryImpl({required this.remoteDataSource});

  final ChatRemoteDataSource remoteDataSource;

  @override
  Future<ConversationListPage> listConversations({
    int page = 1,
    int limit = 20,
  }) async {
    final json = await remoteDataSource.listConversationsRaw(
      page: page,
      limit: limit,
    );
    return ChatMapper.conversationListPageFromJson(json);
  }

  @override
  Future<MessageCursorPage> listMessages({
    required String conversationId,
    String? cursor,
    int limit = 30,
  }) async {
    final json = await remoteDataSource.listMessagesRaw(
      conversationId: conversationId,
      cursor: cursor,
      limit: limit,
    );
    return ChatMapper.messageCursorPageFromJson(json);
  }

  @override
  Future<ChatMessage> sendMessageRest({
    required String conversationId,
    required String body,
    String? clientMessageId,
    String? replyToMessageId,
  }) async {
    final json = await remoteDataSource.sendMessageRaw(
      conversationId: conversationId,
      body: body,
      replyToMessageId: replyToMessageId,
    );
    return ChatMapper.chatMessageFromMap(json, clientMessageId: clientMessageId);
  }

  @override
  Future<ChatMessage> triggerAiPrompt({
    required String conversationId,
    required AiChatPromptType promptType,
    String? userPrompt,
  }) async {
    final json = await remoteDataSource.triggerAiPromptRaw(
      conversationId: conversationId,
      promptKind: promptType.wireName,
      userPrompt: userPrompt,
    );
    return ChatMapper.chatMessageFromMap(json);
  }

  @override
  Future<bool> toggleAiCompanion({
    required String conversationId,
    required bool enabled,
  }) async {
    final json = await remoteDataSource.toggleAiCompanionRaw(
      conversationId: conversationId,
      enabled: enabled,
    );
    return json['aiCompanionEnabled'] as bool? ?? enabled;
  }

  @override
  Future<void> markReadRest({
    required String conversationId,
    required String lastReadMessageId,
  }) {
    return remoteDataSource.markRead(
      conversationId: conversationId,
      lastReadMessageId: lastReadMessageId,
    );
  }

  @override
  Future<String?> getCurrentUserId() {
    return remoteDataSource.getCurrentUserId();
  }

  @override
  void clearUserCache() {
    remoteDataSource.clearUserCache();
  }
}
