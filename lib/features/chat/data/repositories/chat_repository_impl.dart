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
    final dto = await remoteDataSource.listConversations(
      page: page,
      limit: limit,
    );
    return ChatMapper.toConversationListPage(dto);
  }

  @override
  Future<MessageCursorPage> listMessages({
    required String conversationId,
    String? cursor,
    int limit = 30,
  }) async {
    final dto = await remoteDataSource.listMessages(
      conversationId: conversationId,
      cursor: cursor,
      limit: limit,
    );
    return ChatMapper.toMessageCursorPage(dto);
  }

  @override
  Future<ChatMessage> sendMessageRest({
    required String conversationId,
    required String body,
    String? clientMessageId,
  }) async {
    final dto = await remoteDataSource.sendMessage(
      conversationId: conversationId,
      body: body,
    );
    return ChatMapper.toChatMessage(dto, clientMessageId: clientMessageId);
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
