import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_enums.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_message.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_partner_summary.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_policy.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_realtime_events.dart';
import 'package:oanyeh/features/chat/domain/entities/conversation_item.dart';

ChatPartnerSummary makePartner({
  String userId = 'partner-1',
  String displayName = 'Sarah',
}) {
  return ChatPartnerSummary(
    userId: userId,
    displayName: displayName,
    age: 29,
    city: 'Lyon',
    countryCode: 'FR',
    distanceKm: 5,
    bio: 'Discrète et attentive.',
    avatarUrl: null,
    relationshipMode: ChatPartnerRelationshipMode.dating,
    faithPreference: ChatPartnerFaithPreference.withFaith,
    intentions: const <String>['Relation sérieuse'],
    values: const <String>['Honnêteté'],
  );
}

ChatMessage makeMessage({
  required String messageId,
  String conversationId = 'conv-1',
  String senderId = 'user-1',
  String body = 'Bonjour',
  DateTime? createdAt,
  DateTime? readAt,
  String? clientMessageId,
  ChatDeliveryStatus deliveryStatus = ChatDeliveryStatus.sent,
}) {
  return ChatMessage(
    messageId: messageId,
    conversationId: conversationId,
    senderId: senderId,
    body: body,
    createdAt: createdAt ?? DateTime.utc(2026, 11, 28, 10, 0),
    readAt: readAt,
    clientMessageId: clientMessageId,
    deliveryStatus: deliveryStatus,
  );
}

void main() {
  group('ChatPolicy & domain entities', () {
    test('trimBody, isValidMessageBody and isTooLong validate 1..2000 char constraint', () {
      expect(ChatPolicy.trimBody('  Salut  '), 'Salut');
      expect(ChatPolicy.isValidMessageBody('   '), isFalse);
      expect(ChatPolicy.isValidMessageBody('a'), isTrue);
      expect(ChatPolicy.isValidMessageBody('a' * 2000), isTrue);
      expect(ChatPolicy.isValidMessageBody('a' * 2001), isFalse);
      expect(ChatPolicy.isTooLong('a' * 2000), isFalse);
      expect(ChatPolicy.isTooLong('a' * 2001), isTrue);
    });

    test('mergeMessagesIdempotently deduplicates by clientMessageId and messageId in chronological order', () {
      final t1 = DateTime.utc(2026, 11, 28, 10, 0, 0);
      final t2 = DateTime.utc(2026, 11, 28, 10, 1, 0);
      final t3 = DateTime.utc(2026, 11, 28, 10, 2, 0);

      final existing = <ChatMessage>[
        makeMessage(messageId: 'm-1', body: 'Premier', createdAt: t1),
        makeMessage(
          messageId: 'local-cid-2',
          body: 'Deuxième',
          createdAt: t3,
          clientMessageId: 'cid-2',
          deliveryStatus: ChatDeliveryStatus.sending,
        ),
      ];

      // Server confirms optimistic message via clientMessageId + sends duplicate m-1 with readAt.
      final incoming = <ChatMessage>[
        makeMessage(
          messageId: 'm-2',
          body: 'Deuxième',
          createdAt: t2,
          clientMessageId: 'cid-2',
          deliveryStatus: ChatDeliveryStatus.sent,
        ),
        makeMessage(
          messageId: 'm-1',
          body: 'Premier',
          createdAt: t1,
          readAt: t3,
        ),
        // Duplicate m-2 without clientMessageId should still deduplicate by messageId.
        makeMessage(
          messageId: 'm-2',
          body: 'Deuxième',
          createdAt: t2,
        ),
      ];

      final merged = ChatPolicy.mergeMessagesIdempotently(
        existing: existing,
        incoming: incoming,
      );

      expect(merged.length, 2);
      expect(merged[0].messageId, 'm-1');
      expect(merged[0].readAt, t3);
      expect(merged[1].messageId, 'm-2');
      expect(merged[1].clientMessageId, 'cid-2');
      expect(merged[1].deliveryStatus, ChatDeliveryStatus.sent);
      expect(merged[1].createdAt, t2);
    });

    test('applyMessagesRead marks own messages up to lastReadMessageId only', () {
      final t1 = DateTime.utc(2026, 11, 28, 10, 0);
      final t2 = DateTime.utc(2026, 11, 28, 10, 1);
      final t3 = DateTime.utc(2026, 11, 28, 10, 2);
      final readAt = DateTime.utc(2026, 11, 28, 10, 5);

      final messages = <ChatMessage>[
        makeMessage(messageId: 'm-1', senderId: 'me', createdAt: t1),
        makeMessage(messageId: 'm-2', senderId: 'partner-1', createdAt: t2),
        makeMessage(messageId: 'm-3', senderId: 'me', createdAt: t3),
      ];

      final updated = ChatPolicy.applyMessagesRead(
        messages: messages,
        lastReadMessageId: 'm-2',
        readAt: readAt,
        currentUserId: 'me',
        partnerUserId: 'partner-1',
      );

      expect(updated[0].readAt, readAt);
      expect(updated[1].readAt, isNull);
      expect(updated[2].readAt, isNull);
    });

    test('isOwnMessage and latestPartnerMessage handle currentUserId and partner fallback', () {
      final local = makeMessage(
        messageId: 'local-1',
        senderId: '',
        deliveryStatus: ChatDeliveryStatus.sending,
      );
      final mine = makeMessage(messageId: 'm-1', senderId: 'me');
      final partnerMsg = makeMessage(messageId: 'm-2', senderId: 'partner-1');

      expect(
        ChatPolicy.isOwnMessage(message: local, currentUserId: null),
        isTrue,
      );
      expect(
        ChatPolicy.isOwnMessage(
          message: mine,
          currentUserId: 'me',
          partnerUserId: 'partner-1',
        ),
        isTrue,
      );
      expect(
        ChatPolicy.isOwnMessage(
          message: partnerMsg,
          currentUserId: null,
          partnerUserId: 'partner-1',
        ),
        isFalse,
      );
      expect(
        ChatPolicy.isOwnMessage(
          message: mine,
          currentUserId: null,
          partnerUserId: 'partner-1',
        ),
        isTrue,
      );
      expect(
        ChatPolicy.isOwnMessage(message: mine, currentUserId: null),
        isFalse,
      );

      final aiMsg = ChatMessage(
        messageId: 'm-ai',
        conversationId: 'c-1',
        senderId: ChatMessage.aiCompanionSentinelId,
        senderType: MessageSenderType.aiCompanion,
        body: 'Et si vous exploriez ce sujet ?',
        createdAt: DateTime.utc(2026, 11, 28, 12, 3),
      );

      expect(
        ChatPolicy.isOwnMessage(
          message: aiMsg,
          currentUserId: 'me',
          partnerUserId: 'partner-1',
        ),
        isFalse,
      );
      expect(
        ChatPolicy.latestPartnerMessage(
          <ChatMessage>[mine, partnerMsg, local, aiMsg],
          currentUserId: 'me',
          partnerUserId: 'partner-1',
        ),
        partnerMsg,
      );
    });

    test('sortConversations orders by most recent activity descending', () {
      final partner = makePartner();
      final older = ConversationItem(
        conversationId: 'c-old',
        matchId: 'm-old',
        isReadOnly: false,
        unreadCount: 0,
        lastMessageAt: DateTime.utc(2026, 11, 28, 9, 0),
        partner: partner,
      );
      final newer = ConversationItem(
        conversationId: 'c-new',
        matchId: 'm-new',
        isReadOnly: false,
        unreadCount: 2,
        lastMessageAt: DateTime.utc(2026, 11, 28, 12, 0),
        partner: partner,
      );
      final empty = ConversationItem(
        conversationId: 'c-empty',
        matchId: 'm-empty',
        isReadOnly: false,
        unreadCount: 0,
        partner: partner,
      );

      final sorted = ChatPolicy.sortConversations(
        <ConversationItem>[empty, older, newer],
      );
      expect(
        sorted.map((ConversationItem c) => c.conversationId).toList(),
        <String>['c-new', 'c-old', 'c-empty'],
      );
    });

    test('value equality, copyWith, and realtime event models behave consistently', () {
      final p1 = makePartner();
      final p2 = makePartner();
      expect(p1, p2);
      expect(p1.hashCode, p2.hashCode);

      final msg = makeMessage(
        messageId: 'm-1',
        clientMessageId: 'cid-1',
        readAt: DateTime.utc(2026, 11, 28, 10, 5),
      );
      expect(msg.isRead, isTrue);
      expect(msg.isPending, isFalse);
      expect(msg.isFailed, isFalse);
      final cleared = msg.copyWith(clearReadAt: true, clearClientMessageId: true);
      expect(cleared.readAt, isNull);
      expect(cleared.clientMessageId, isNull);

      final conv = ConversationItem(
        conversationId: 'c-1',
        matchId: 'match-1',
        isReadOnly: false,
        unreadCount: 1,
        lastMessage: msg,
        lastMessageAt: msg.createdAt,
        partner: p1,
      );
      final convCopy = conv.copyWith(isReadOnly: true, unreadCount: 0);
      expect(convCopy.isReadOnly, isTrue);
      expect(convCopy.unreadCount, 0);
      expect(
        convCopy.copyWith(clearLastMessage: true, clearLastMessageAt: true)
            .lastMessage,
        isNull,
      );

      const pageMeta = ChatPagePagination(
        page: 1,
        limit: 20,
        total: 40,
        totalPages: 2,
      );
      expect(pageMeta.hasNextPage, isTrue);

      final listPage1 = ConversationListPage(
        items: <ConversationItem>[conv],
        pagination: pageMeta,
      );
      final listPage2 = ConversationListPage(
        items: <ConversationItem>[conv],
        pagination: pageMeta,
      );
      expect(listPage1, listPage2);
      expect(listPage1.hashCode, listPage2.hashCode);

      final cursorPage1 = MessageCursorPage(
        items: <ChatMessage>[msg],
        nextCursor: 'cur-1',
        hasMore: true,
      );
      final cursorPage2 = MessageCursorPage(
        items: <ChatMessage>[msg],
        nextCursor: 'cur-1',
        hasMore: true,
      );
      expect(cursorPage1, cursorPage2);
      expect(cursorPage1.hashCode, cursorPage2.hashCode);

      final ack = ChatSendAck(
        messageId: 'm-1',
        clientMessageId: 'cid-1',
        createdAt: DateTime.utc(2026, 11, 28),
      );
      expect(ack.messageId, 'm-1');
      const join = ChatJoinResult(joined: true);
      expect(join.joined, isTrue);
    });
  });
}
