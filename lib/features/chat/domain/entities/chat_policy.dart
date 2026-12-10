import 'chat_enums.dart';
import 'chat_message.dart';
import 'conversation_item.dart';

/// Pure domain rules for chat message validation, idempotent insertion via
/// `clientMessageId`, chronological ordering, and read-receipt propagation.
abstract final class ChatPolicy {
  static const int minMessageLength = 1;
  static const int maxMessageLength = 2000;
  static const int defaultConversationsPageSize = 20;
  static const int defaultMessagesPageSize = 30;
  static const Duration typingIdleDuration = Duration(seconds: 3);
  static const Duration typingRemoteExpiryDuration = Duration(seconds: 5);
  static const Duration socketAckTimeout = Duration(seconds: 5);

  static String trimBody(String raw) => raw.trim();

  static bool isValidMessageBody(String raw) {
    final trimmed = raw.trim();
    return trimmed.length >= minMessageLength &&
        trimmed.length <= maxMessageLength;
  }

  static bool isTooLong(String raw) => raw.trim().length > maxMessageLength;

  /// Merges [incoming] messages into [existing] idempotently using both
  /// `messageId` and `clientMessageId`, returning an unmodifiable list ordered
  /// chronologically from oldest to newest.
  static List<ChatMessage> mergeMessagesIdempotently({
    required List<ChatMessage> existing,
    required Iterable<ChatMessage> incoming,
  }) {
    final merged = List<ChatMessage>.from(existing);

    for (final candidate in incoming) {
      final byIdIndex = merged.indexWhere(
        (ChatMessage m) => m.messageId == candidate.messageId,
      );
      final clientId = candidate.clientMessageId;
      final byClientIdIndex = (clientId == null || clientId.isEmpty)
          ? -1
          : merged.indexWhere(
              (ChatMessage m) => m.clientMessageId == clientId,
            );

      final targetIndex = byIdIndex != -1 ? byIdIndex : byClientIdIndex;
      if (targetIndex == -1) {
        merged.add(candidate);
        continue;
      }

      final current = merged[targetIndex];
      final resolvedReadAt = candidate.readAt ?? current.readAt;
      final resolvedClientId = candidate.clientMessageId ?? current.clientMessageId;
      final resolvedStatus =
          current.deliveryStatus == ChatDeliveryStatus.sent ||
                  candidate.deliveryStatus == ChatDeliveryStatus.sent
              ? ChatDeliveryStatus.sent
              : candidate.deliveryStatus;

      // Prefer real server IDs over temporary optimistic `local-*` IDs.
      final candidateIsLocal = candidate.messageId.startsWith('local-');
      final currentIsLocal = current.messageId.startsWith('local-');
      final resolvedMessageId = (!candidateIsLocal)
          ? candidate.messageId
          : (currentIsLocal ? candidate.messageId : current.messageId);
      final resolvedCreatedAt =
          (!candidateIsLocal && currentIsLocal)
              ? candidate.createdAt
              : (current.createdAt.isBefore(candidate.createdAt)
                  ? current.createdAt
                  : candidate.createdAt);

      merged[targetIndex] = current.copyWith(
        messageId: resolvedMessageId,
        senderId: candidate.senderId.isNotEmpty
            ? candidate.senderId
            : current.senderId,
        senderType: candidate.isAiCompanion
            ? MessageSenderType.aiCompanion
            : current.senderType,
        replyToMessageId: candidate.replyToMessageId ?? current.replyToMessageId,
        replyTo: candidate.replyTo ?? current.replyTo,
        body: candidate.body.isNotEmpty ? candidate.body : current.body,
        createdAt: resolvedCreatedAt,
        readAt: resolvedReadAt,
        clientMessageId: resolvedClientId,
        deliveryStatus: resolvedStatus,
      );
    }

    merged.sort((ChatMessage a, ChatMessage b) {
      final timeCmp = a.createdAt.compareTo(b.createdAt);
      if (timeCmp != 0) {
        return timeCmp;
      }
      return a.messageId.compareTo(b.messageId);
    });

    return List<ChatMessage>.unmodifiable(merged);
  }

  /// Marks outgoing messages of [currentUserId] as read up to [lastReadMessageId].
  static List<ChatMessage> applyMessagesRead({
    required List<ChatMessage> messages,
    required String lastReadMessageId,
    required DateTime readAt,
    required String? currentUserId,
    String? partnerUserId,
  }) {
    final targetIndex = messages.indexWhere(
      (ChatMessage m) => m.messageId == lastReadMessageId,
    );
    final cutoffTime = targetIndex != -1 ? messages[targetIndex].createdAt : null;

    return List<ChatMessage>.unmodifiable(
      messages.map((ChatMessage msg) {
        final isMine = isOwnMessage(
          message: msg,
          currentUserId: currentUserId,
          partnerUserId: partnerUserId,
        );
        if (!isMine || msg.readAt != null) {
          return msg;
        }
        final matchesTarget = msg.messageId == lastReadMessageId ||
            (cutoffTime != null && !msg.createdAt.isAfter(cutoffTime)) ||
            (cutoffTime == null && !msg.createdAt.isAfter(readAt));
        return matchesTarget ? msg.copyWith(readAt: readAt) : msg;
      }),
    );
  }

  /// Resolves whether [message] was sent by the local user.
  static bool isOwnMessage({
    required ChatMessage message,
    required String? currentUserId,
    String? partnerUserId,
  }) {
    if (message.isAiCompanion) {
      return false;
    }
    if (message.messageId.startsWith('local-')) {
      return true;
    }
    if (currentUserId != null && currentUserId.isNotEmpty) {
      return message.senderId == currentUserId;
    }
    if (partnerUserId != null && partnerUserId.isNotEmpty) {
      return message.senderId != partnerUserId;
    }
    return false;
  }

  /// Finds the latest confirmed partner message to acknowledge via `mark_read`
  /// or report, explicitly ignoring `AI_COMPANION` messages.
  static ChatMessage? latestPartnerMessage(
    List<ChatMessage> messages, {
    required String? currentUserId,
    String? partnerUserId,
  }) {
    for (var i = messages.length - 1; i >= 0; i--) {
      final msg = messages[i];
      if (!msg.isAiCompanion &&
          !msg.messageId.startsWith('local-') &&
          !isOwnMessage(
            message: msg,
            currentUserId: currentUserId,
            partnerUserId: partnerUserId,
          )) {
        return msg;
      }
    }
    return null;
  }

  /// Sorts conversations with most recent activity first.
  static List<ConversationItem> sortConversations(
    Iterable<ConversationItem> items,
  ) {
    final sorted = List<ConversationItem>.from(items);
    sorted.sort((ConversationItem a, ConversationItem b) {
      final aTime = a.lastMessageAt ?? a.lastMessage?.createdAt;
      final bTime = b.lastMessageAt ?? b.lastMessage?.createdAt;
      if (aTime == null && bTime == null) {
        return a.conversationId.compareTo(b.conversationId);
      }
      if (aTime == null) {
        return 1;
      }
      if (bTime == null) {
        return -1;
      }
      final cmp = bTime.compareTo(aTime);
      if (cmp != 0) {
        return cmp;
      }
      return a.conversationId.compareTo(b.conversationId);
    });
    return List<ConversationItem>.unmodifiable(sorted);
  }
}
