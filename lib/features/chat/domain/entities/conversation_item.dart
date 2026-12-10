import 'chat_message.dart';
import 'chat_partner_summary.dart';

/// Page-based pagination metadata for conversations list.
class ChatPagePagination {
  const ChatPagePagination({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });

  final int page;
  final int limit;
  final int total;
  final int totalPages;

  bool get hasNextPage => page < totalPages;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ChatPagePagination &&
            other.page == page &&
            other.limit == limit &&
            other.total == total &&
            other.totalPages == totalPages;
  }

  @override
  int get hashCode => Object.hash(page, limit, total, totalPages);
}

/// Single conversation summary returned by `GET /api/v1/conversations`.
class ConversationItem {
  const ConversationItem({
    required this.conversationId,
    required this.matchId,
    required this.isReadOnly,
    required this.unreadCount,
    required this.partner,
    this.aiCompanionEnabled = true,
    this.lastMessage,
    this.lastMessageAt,
  });

  final String conversationId;
  final String matchId;
  final bool isReadOnly;
  final bool aiCompanionEnabled;
  final int unreadCount;
  final ChatMessage? lastMessage;
  final DateTime? lastMessageAt;
  final ChatPartnerSummary partner;

  ConversationItem copyWith({
    String? conversationId,
    String? matchId,
    bool? isReadOnly,
    bool? aiCompanionEnabled,
    int? unreadCount,
    ChatMessage? lastMessage,
    bool clearLastMessage = false,
    DateTime? lastMessageAt,
    bool clearLastMessageAt = false,
    ChatPartnerSummary? partner,
  }) {
    return ConversationItem(
      conversationId: conversationId ?? this.conversationId,
      matchId: matchId ?? this.matchId,
      isReadOnly: isReadOnly ?? this.isReadOnly,
      aiCompanionEnabled: aiCompanionEnabled ?? this.aiCompanionEnabled,
      unreadCount: unreadCount ?? this.unreadCount,
      lastMessage:
          clearLastMessage ? null : (lastMessage ?? this.lastMessage),
      lastMessageAt:
          clearLastMessageAt ? null : (lastMessageAt ?? this.lastMessageAt),
      partner: partner ?? this.partner,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ConversationItem &&
            other.conversationId == conversationId &&
            other.matchId == matchId &&
            other.isReadOnly == isReadOnly &&
            other.aiCompanionEnabled == aiCompanionEnabled &&
            other.unreadCount == unreadCount &&
            other.lastMessage == lastMessage &&
            other.lastMessageAt == lastMessageAt &&
            other.partner == partner;
  }

  @override
  int get hashCode => Object.hash(
        conversationId,
        matchId,
        isReadOnly,
        aiCompanionEnabled,
        unreadCount,
        lastMessage,
        lastMessageAt,
        partner,
      );
}

/// Paginated list of conversations.
class ConversationListPage {
  const ConversationListPage({
    required this.items,
    required this.pagination,
  });

  final List<ConversationItem> items;
  final ChatPagePagination pagination;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ConversationListPage &&
            _conversationListEquals(other.items, items) &&
            other.pagination == pagination;
  }

  @override
  int get hashCode => Object.hash(Object.hashAll(items), pagination);
}

/// Cursor-paginated messages batch returned by `GET /api/v1/conversations/{id}/messages`.
class MessageCursorPage {
  const MessageCursorPage({
    required this.items,
    required this.hasMore,
    this.nextCursor,
    this.aiCompanionEnabled,
  });

  final List<ChatMessage> items;
  final String? nextCursor;
  final bool hasMore;
  final bool? aiCompanionEnabled;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MessageCursorPage &&
            _messageListEquals(other.items, items) &&
            other.nextCursor == nextCursor &&
            other.hasMore == hasMore &&
            other.aiCompanionEnabled == aiCompanionEnabled;
  }

  @override
  int get hashCode =>
      Object.hash(Object.hashAll(items), nextCursor, hasMore, aiCompanionEnabled);
}

bool _conversationListEquals(
  List<ConversationItem> a,
  List<ConversationItem> b,
) {
  if (identical(a, b)) {
    return true;
  }
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}

bool _messageListEquals(List<ChatMessage> a, List<ChatMessage> b) {
  if (identical(a, b)) {
    return true;
  }
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
