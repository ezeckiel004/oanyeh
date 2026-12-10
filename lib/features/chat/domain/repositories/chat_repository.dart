import '../entities/chat_enums.dart';
import '../entities/chat_message.dart';
import '../entities/conversation_item.dart';

/// Abstract REST repository contract for chat conversations and message history (F6).
abstract interface class ChatRepository {
  Future<ConversationListPage> listConversations({
    int page = 1,
    int limit = 20,
  });

  Future<MessageCursorPage> listMessages({
    required String conversationId,
    String? cursor,
    int limit = 30,
  });

  Future<ChatMessage> sendMessageRest({
    required String conversationId,
    required String body,
    String? clientMessageId,
    String? replyToMessageId,
  });

  Future<ChatMessage> triggerAiPrompt({
    required String conversationId,
    required AiChatPromptType promptType,
    String? userPrompt,
  });

  Future<bool> toggleAiCompanion({
    required String conversationId,
    required bool enabled,
  });

  Future<void> markReadRest({
    required String conversationId,
    required String lastReadMessageId,
  });

  Future<String?> getCurrentUserId();

  void clearUserCache();
}
