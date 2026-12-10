import 'package:oanyeh_api/oanyeh_api.dart';

import '../../domain/entities/chat_enums.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/chat_partner_summary.dart';
import '../../domain/entities/chat_policy.dart';
import '../../domain/entities/chat_realtime_events.dart';
import '../../domain/entities/conversation_item.dart';

/// Maps OpenAPI chat DTOs (`oanyeh_api`) and `/realtime` Socket.IO payloads
/// into pure chat domain entities.
abstract final class ChatMapper {
  static ChatPartnerRelationshipMode mapRelationshipMode(
    RelationshipMode mode,
  ) {
    return switch (mode) {
      RelationshipMode.DATING => ChatPartnerRelationshipMode.dating,
      RelationshipMode.FRIENDSHIP => ChatPartnerRelationshipMode.friendship,
      RelationshipMode.BOTH => ChatPartnerRelationshipMode.both,
      RelationshipMode.unknownDefaultOpenApi =>
        ChatPartnerRelationshipMode.unknown,
    };
  }

  static ChatPartnerFaithPreference mapFaithPreference(FaithPreference faith) {
    return switch (faith) {
      FaithPreference.WITH_FAITH => ChatPartnerFaithPreference.withFaith,
      FaithPreference.WITHOUT_FAITH => ChatPartnerFaithPreference.withoutFaith,
      FaithPreference.unknownDefaultOpenApi =>
        ChatPartnerFaithPreference.unknown,
    };
  }

  static ChatPartnerSummary toPartnerSummary(PublicPartnerProfileSummary dto) {
    return ChatPartnerSummary(
      userId: dto.userId,
      displayName: dto.displayName,
      age: dto.age,
      city: dto.city,
      countryCode: dto.countryCode,
      distanceKm: dto.distanceKm,
      bio: dto.bio,
      avatarUrl: dto.avatarUrl,
      relationshipMode: mapRelationshipMode(dto.relationshipMode),
      faithPreference: mapFaithPreference(dto.faithPreference),
      intentions: List<String>.unmodifiable(dto.intentions),
      values: List<String>.unmodifiable(dto.values),
    );
  }

  static ChatMessage toChatMessage(
    MessageView dto, {
    String? clientMessageId,
  }) {
    return ChatMessage(
      messageId: dto.messageId,
      conversationId: dto.conversationId,
      senderId: dto.senderId,
      body: dto.body,
      createdAt: dto.createdAt.toUtc(),
      readAt: dto.readAt?.toUtc(),
      clientMessageId: clientMessageId,
      deliveryStatus: ChatDeliveryStatus.sent,
    );
  }

  static ConversationItem toConversationItem(ConversationListItemView dto) {
    return ConversationItem(
      conversationId: dto.conversationId,
      matchId: dto.matchId,
      isReadOnly: dto.isReadOnly,
      unreadCount: dto.unreadCount,
      lastMessage:
          dto.lastMessage == null ? null : toChatMessage(dto.lastMessage!),
      lastMessageAt: dto.lastMessageAt?.toUtc(),
      partner: toPartnerSummary(dto.partner),
    );
  }

  static ChatPagePagination toPagination(PagePaginationMeta dto) {
    return ChatPagePagination(
      page: dto.page,
      limit: dto.limit,
      total: dto.total,
      totalPages: dto.totalPages,
    );
  }

  static ConversationListPage toConversationListPage(
    ConversationListResponse dto,
  ) {
    return ConversationListPage(
      items: ChatPolicy.sortConversations(dto.items.map(toConversationItem)),
      pagination: toPagination(dto.pagination),
    );
  }

  static MessageSenderType mapSenderTypeString(
    String? raw, {
    String? senderId,
  }) {
    final normalized = raw?.trim().toUpperCase();
    if (normalized == 'AI_COMPANION' ||
        senderId == ChatMessage.aiCompanionSentinelId) {
      return MessageSenderType.aiCompanion;
    }
    return MessageSenderType.user;
  }

  static ChatPartnerRelationshipMode mapRelationshipModeString(String? mode) {
    return switch (mode?.trim().toUpperCase()) {
      'DATING' => ChatPartnerRelationshipMode.dating,
      'FRIENDSHIP' => ChatPartnerRelationshipMode.friendship,
      'BOTH' => ChatPartnerRelationshipMode.both,
      _ => ChatPartnerRelationshipMode.unknown,
    };
  }

  static ChatPartnerFaithPreference mapFaithPreferenceString(String? faith) {
    return switch (faith?.trim().toUpperCase()) {
      'WITH_FAITH' => ChatPartnerFaithPreference.withFaith,
      'WITHOUT_FAITH' => ChatPartnerFaithPreference.withoutFaith,
      _ => ChatPartnerFaithPreference.unknown,
    };
  }

  static ChatPartnerSummary partnerSummaryFromMap(Map<String, dynamic> map) {
    return ChatPartnerSummary(
      userId: _readString(map['userId']) ?? '',
      displayName: _readString(map['displayName']) ?? '',
      age: _readInt(map['age']) ?? 18,
      city: _readString(map['city']),
      countryCode: _readString(map['countryCode']) ?? '',
      distanceKm: _readInt(map['distanceKm']),
      bio: _readString(map['bio']),
      avatarUrl: _readString(map['avatarUrl']),
      relationshipMode:
          mapRelationshipModeString(_readString(map['relationshipMode'])),
      faithPreference:
          mapFaithPreferenceString(_readString(map['faithPreference'])),
      intentions: _readStringList(map['intentions']),
      values: _readStringList(map['values']),
    );
  }

  static ChatReplyPreview? replyPreviewFromMap(Map<String, dynamic>? map) {
    if (map == null) {
      return null;
    }
    final messageId = _readString(map['messageId']);
    final body = _readString(map['body']);
    if (messageId == null || body == null) {
      return null;
    }
    final senderTypeRaw = _readString(map['senderType']);
    final rawSenderId = _readString(map['senderId']);
    final senderType = mapSenderTypeString(
      senderTypeRaw,
      senderId: rawSenderId,
    );
    final senderId = rawSenderId ??
        (senderType == MessageSenderType.aiCompanion
            ? ChatMessage.aiCompanionSentinelId
            : '');
    return ChatReplyPreview(
      messageId: messageId,
      senderId: senderId,
      senderType: senderType,
      body: body,
      createdAt: _readDateTime(map['createdAt']) ?? DateTime.now().toUtc(),
    );
  }

  static ChatMessage chatMessageFromMap(
    Map<String, dynamic> map, {
    String? clientMessageId,
  }) {
    final senderTypeRaw = _readString(map['senderType']);
    final rawSenderId = _readString(map['senderId']);
    final senderType = mapSenderTypeString(
      senderTypeRaw,
      senderId: rawSenderId,
    );
    final resolvedSenderId = rawSenderId ??
        (senderType == MessageSenderType.aiCompanion
            ? ChatMessage.aiCompanionSentinelId
            : '');
    final replyTo = replyPreviewFromMap(_asMap(map['replyTo']));
    final replyToMessageId =
        _readString(map['replyToMessageId']) ?? replyTo?.messageId;
    return ChatMessage(
      messageId: _readString(map['messageId']) ?? '',
      conversationId: _readString(map['conversationId']) ?? '',
      senderId: resolvedSenderId,
      senderType: senderType,
      replyToMessageId: replyToMessageId,
      replyTo: replyTo,
      body: _readString(map['body']) ?? '',
      createdAt: _readDateTime(map['createdAt']) ?? DateTime.now().toUtc(),
      readAt: _readDateTime(map['readAt']),
      clientMessageId: clientMessageId ?? _readString(map['clientMessageId']),
      deliveryStatus: ChatDeliveryStatus.sent,
    );
  }

  static ConversationItem conversationItemFromMap(Map<String, dynamic> map) {
    final lastMessageMap = _asMap(map['lastMessage']);
    final partnerMap = _asMap(map['partner']) ?? const <String, dynamic>{};
    return ConversationItem(
      conversationId: _readString(map['conversationId']) ?? '',
      matchId: _readString(map['matchId']) ?? '',
      isReadOnly: _readBool(map['isReadOnly']) ?? false,
      aiCompanionEnabled: _readBool(map['aiCompanionEnabled']) ?? true,
      unreadCount: _readInt(map['unreadCount']) ?? 0,
      lastMessage:
          lastMessageMap == null ? null : chatMessageFromMap(lastMessageMap),
      lastMessageAt: _readDateTime(map['lastMessageAt']),
      partner: partnerSummaryFromMap(partnerMap),
    );
  }

  static ChatPagePagination paginationFromMap(Map<String, dynamic> map) {
    return ChatPagePagination(
      page: _readInt(map['page']) ?? 1,
      limit: _readInt(map['limit']) ?? 20,
      total: _readInt(map['total']) ?? 0,
      totalPages: _readInt(map['totalPages']) ?? 1,
    );
  }

  static ConversationListPage conversationListPageFromJson(
    Map<String, dynamic> map,
  ) {
    final rawItems = map['items'];
    final items = <ConversationItem>[
      if (rawItems is List)
        for (final entry in rawItems)
          if (_asMap(entry) case final itemMap?)
            conversationItemFromMap(itemMap),
    ];
    final paginationMap =
        _asMap(map['pagination']) ?? const <String, dynamic>{};
    return ConversationListPage(
      items: ChatPolicy.sortConversations(items),
      pagination: paginationFromMap(paginationMap),
    );
  }

  static MessageCursorPage messageCursorPageFromJson(Map<String, dynamic> map) {
    final rawItems = map['items'];
    final parsedItems = <ChatMessage>[
      if (rawItems is List)
        for (final entry in rawItems)
          if (_asMap(entry) case final itemMap?) chatMessageFromMap(itemMap),
    ];
    final normalized = ChatPolicy.mergeMessagesIdempotently(
      existing: const <ChatMessage>[],
      incoming: parsedItems,
    );
    return MessageCursorPage(
      items: normalized,
      nextCursor: _readString(map['nextCursor']),
      hasMore: _readBool(map['hasMore']) ?? false,
      aiCompanionEnabled: _readBool(map['aiCompanionEnabled']),
    );
  }

  static MessageCursorPage toMessageCursorPage(MessageCursorResponse dto) {
    final normalized = ChatPolicy.mergeMessagesIdempotently(
      existing: const <ChatMessage>[],
      incoming: dto.items.map(toChatMessage),
    );
    return MessageCursorPage(
      items: normalized,
      nextCursor: dto.nextCursor,
      hasMore: dto.hasMore,
    );
  }

  static ChatConnectedRealtimeEvent? tryParseConnected(dynamic raw) {
    final map = _asMap(raw);
    if (map == null) {
      return null;
    }
    final userId = _readString(map['userId']);
    if (userId == null) {
      return null;
    }
    final serverTime = _readDateTime(map['serverTime']) ?? DateTime.now().toUtc();
    return ChatConnectedRealtimeEvent(userId: userId, serverTime: serverTime);
  }

  static ChatSystemErrorRealtimeEvent? tryParseSystemError(dynamic raw) {
    final map = _asMap(raw);
    if (map == null) {
      return null;
    }
    final errorCode = _readString(map['errorCode']) ?? 'INTERNAL_ERROR';
    final message = _readString(map['message']) ?? '';
    return ChatSystemErrorRealtimeEvent(
      errorCode: errorCode,
      message: message,
      timestamp: _readDateTime(map['timestamp']),
    );
  }

  static ChatMessageCreatedRealtimeEvent? tryParseMessageCreated(dynamic raw) {
    final map = _asMap(raw);
    if (map == null) {
      return null;
    }
    final messageId = _readString(map['messageId']);
    final conversationId = _readString(map['conversationId']);
    final senderTypeRaw = _readString(map['senderType']);
    final rawSenderId = _readString(map['senderId']);
    final senderType = mapSenderTypeString(
      senderTypeRaw,
      senderId: rawSenderId,
    );
    final senderId = rawSenderId ??
        (senderType == MessageSenderType.aiCompanion
            ? ChatMessage.aiCompanionSentinelId
            : null);
    final body = _readString(map['body']);
    if (messageId == null ||
        conversationId == null ||
        senderId == null ||
        body == null) {
      return null;
    }
    final createdAt = _readDateTime(map['createdAt']) ?? DateTime.now().toUtc();
    final readAt = _readDateTime(map['readAt']);
    final clientMessageId = _readString(map['clientMessageId']);
    final replyTo = replyPreviewFromMap(_asMap(map['replyTo']));
    final replyToMessageId =
        _readString(map['replyToMessageId']) ?? replyTo?.messageId;
    return ChatMessageCreatedRealtimeEvent(
      message: ChatMessage(
        messageId: messageId,
        conversationId: conversationId,
        senderId: senderId,
        senderType: senderType,
        replyToMessageId: replyToMessageId,
        replyTo: replyTo,
        body: body,
        createdAt: createdAt,
        readAt: readAt,
        clientMessageId: clientMessageId,
        deliveryStatus: ChatDeliveryStatus.sent,
      ),
    );
  }

  static ChatMessagesReadRealtimeEvent? tryParseMessagesRead(dynamic raw) {
    final map = _asMap(raw);
    if (map == null) {
      return null;
    }
    final conversationId = _readString(map['conversationId']);
    final readerId = _readString(map['readerId']);
    final lastReadMessageId = _readString(map['lastReadMessageId']);
    if (conversationId == null ||
        readerId == null ||
        lastReadMessageId == null) {
      return null;
    }
    final readAt = _readDateTime(map['readAt']) ?? DateTime.now().toUtc();
    return ChatMessagesReadRealtimeEvent(
      conversationId: conversationId,
      readerId: readerId,
      lastReadMessageId: lastReadMessageId,
      readAt: readAt,
    );
  }

  static ChatTypingRealtimeEvent? tryParseTyping(dynamic raw) {
    final map = _asMap(raw);
    if (map == null) {
      return null;
    }
    final conversationId = _readString(map['conversationId']);
    final userId = _readString(map['userId']);
    final isTyping = map['isTyping'];
    if (conversationId == null || userId == null || isTyping is! bool) {
      return null;
    }
    return ChatTypingRealtimeEvent(
      conversationId: conversationId,
      userId: userId,
      isTyping: isTyping,
    );
  }

  static ChatJourneyStatusChangedRealtimeEvent? tryParseJourneyStatusChanged(
    dynamic raw,
  ) {
    final map = _asMap(raw);
    if (map == null) {
      return null;
    }
    final journeyId = _readString(map['journeyId']);
    final status = _readString(map['status']);
    if (journeyId == null || status == null) {
      return null;
    }
    final changedAt = _readDateTime(map['changedAt']) ?? DateTime.now().toUtc();
    return ChatJourneyStatusChangedRealtimeEvent(
      journeyId: journeyId,
      status: status,
      changedAt: changedAt,
    );
  }

  static ChatMatchCreatedRealtimeEvent? tryParseMatchCreated(dynamic raw) {
    final map = _asMap(raw);
    if (map == null) {
      return null;
    }
    final matchId = _readString(map['matchId']);
    final journeyId = _readString(map['journeyId']);
    final conversationId = _readString(map['conversationId']);
    final partnerMap = _asMap(map['partner']);
    final partnerUserId =
        partnerMap == null ? null : _readString(partnerMap['userId']);
    final partnerDisplayName =
        partnerMap == null ? null : _readString(partnerMap['displayName']);
    if (matchId == null ||
        journeyId == null ||
        conversationId == null ||
        partnerUserId == null ||
        partnerDisplayName == null) {
      return null;
    }
    return ChatMatchCreatedRealtimeEvent(
      matchId: matchId,
      journeyId: journeyId,
      conversationId: conversationId,
      partnerUserId: partnerUserId,
      partnerDisplayName: partnerDisplayName,
      matchedAt: _readDateTime(map['matchedAt']),
    );
  }

  static Map<String, dynamic>? _asMap(dynamic raw) {
    if (raw is Map<String, dynamic>) {
      return raw;
    }
    if (raw is Map<Object?, Object?>) {
      return <String, dynamic>{
        for (final entry in raw.entries)
          if (entry.key != null) entry.key.toString(): entry.value,
      };
    }
    return null;
  }

  static String? _readString(dynamic value) {
    if (value == null) {
      return null;
    }
    final text = value.toString();
    return text.isEmpty ? null : text;
  }

  static DateTime? _readDateTime(dynamic value) {
    if (value is DateTime) {
      return value.toUtc();
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value)?.toUtc();
    }
    return null;
  }

  static int? _readInt(dynamic value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }

  static bool? _readBool(dynamic value) {
    if (value is bool) {
      return value;
    }
    if (value is String) {
      if (value.toLowerCase() == 'true') {
        return true;
      }
      if (value.toLowerCase() == 'false') {
        return false;
      }
    }
    return null;
  }

  static List<String> _readStringList(dynamic value) {
    if (value is List) {
      return List<String>.unmodifiable(
        value
            .where((entry) => entry != null && entry.toString().isNotEmpty)
            .map((entry) => entry.toString()),
      );
    }
    return const <String>[];
  }
}
