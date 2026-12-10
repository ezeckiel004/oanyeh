import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/app/router/app_router.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/chat/data/chat_data_providers.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_enums.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_message.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_realtime_events.dart';
import 'package:oanyeh/features/chat/domain/entities/conversation_item.dart';
import 'package:oanyeh/features/chat/domain/repositories/chat_realtime_repository.dart';
import 'package:oanyeh/features/chat/domain/repositories/chat_repository.dart';
import 'package:oanyeh/features/chat/presentation/providers/chat_notifier.dart';

import 'chat_policy_and_entities_test.dart';

class FakeChatRepository implements ChatRepository {
  ConversationListPage? conversationsPage1;
  ConversationListPage? conversationsPage2;
  final Map<String, MessageCursorPage> messagePagesByCursor =
      <String, MessageCursorPage>{};
  MessageCursorPage? initialMessagesPage;
  String? currentUserId = 'user-me';

  AppFailure? nextConversationsError;
  AppFailure? nextMessagesError;
  AppFailure? nextSendError;
  AppFailure? nextAiPromptError;
  AppFailure? nextToggleAiError;

  int listConversationsCalls = 0;
  int listMessagesCalls = 0;
  int sendMessageRestCalls = 0;
  int triggerAiPromptCalls = 0;
  int toggleAiCompanionCalls = 0;
  int markReadRestCalls = 0;
  int clearUserCacheCalls = 0;

  String? lastMessagesCursor;
  String? lastRestSentBody;
  String? lastRestSentClientId;
  String? lastRestReplyToMessageId;
  String? lastMarkedReadRestId;
  AiChatPromptType? lastAiPromptType;
  String? lastAiUserPrompt;
  bool? lastToggledAiEnabled;

  Future<ChatMessage> Function({
    required String conversationId,
    required String body,
    String? clientMessageId,
  })? customSendRest;

  @override
  Future<ConversationListPage> listConversations({
    int page = 1,
    int limit = 20,
  }) async {
    listConversationsCalls++;
    if (nextConversationsError != null) {
      throw nextConversationsError!;
    }
    if (page > 1 && conversationsPage2 != null) {
      return conversationsPage2!;
    }
    return conversationsPage1 ??
        const ConversationListPage(
          items: <ConversationItem>[],
          pagination: ChatPagePagination(
            page: 1,
            limit: 20,
            total: 0,
            totalPages: 1,
          ),
        );
  }

  @override
  Future<MessageCursorPage> listMessages({
    required String conversationId,
    String? cursor,
    int limit = 30,
  }) async {
    listMessagesCalls++;
    lastMessagesCursor = cursor;
    if (nextMessagesError != null) {
      throw nextMessagesError!;
    }
    if (cursor != null && messagePagesByCursor.containsKey(cursor)) {
      return messagePagesByCursor[cursor]!;
    }
    return initialMessagesPage ??
        const MessageCursorPage(items: <ChatMessage>[], hasMore: false);
  }

  @override
  Future<ChatMessage> sendMessageRest({
    required String conversationId,
    required String body,
    String? clientMessageId,
    String? replyToMessageId,
  }) async {
    sendMessageRestCalls++;
    lastRestSentBody = body;
    lastRestSentClientId = clientMessageId;
    lastRestReplyToMessageId = replyToMessageId;
    if (customSendRest != null) {
      return customSendRest!(
        conversationId: conversationId,
        body: body,
        clientMessageId: clientMessageId,
      );
    }
    if (nextSendError != null) {
      throw nextSendError!;
    }
    ChatReplyPreview? replyPreview;
    if (replyToMessageId != null) {
      final source = initialMessagesPage?.items
          .where((ChatMessage m) => m.messageId == replyToMessageId)
          .firstOrNull;
      replyPreview = source?.toReplyPreview();
    }
    return ChatMessage(
      messageId: 'rest-msg-$sendMessageRestCalls',
      conversationId: conversationId,
      senderId: currentUserId ?? 'user-me',
      replyToMessageId: replyToMessageId,
      replyTo: replyPreview,
      body: body,
      createdAt: DateTime.utc(2026, 11, 28, 12, 0),
      clientMessageId: clientMessageId,
    );
  }

  @override
  Future<ChatMessage> triggerAiPrompt({
    required String conversationId,
    required AiChatPromptType promptType,
    String? userPrompt,
  }) async {
    triggerAiPromptCalls++;
    lastAiPromptType = promptType;
    lastAiUserPrompt = userPrompt;
    if (nextAiPromptError != null) {
      throw nextAiPromptError!;
    }
    return ChatMessage(
      messageId: 'ai-msg-$triggerAiPromptCalls',
      conversationId: conversationId,
      senderId: ChatMessage.aiCompanionSentinelId,
      senderType: MessageSenderType.aiCompanion,
      body: 'Oanyeh suggestion (${promptType.wireName})',
      createdAt: DateTime.utc(2026, 11, 28, 12, 5),
    );
  }

  @override
  Future<bool> toggleAiCompanion({
    required String conversationId,
    required bool enabled,
  }) async {
    toggleAiCompanionCalls++;
    lastToggledAiEnabled = enabled;
    if (nextToggleAiError != null) {
      throw nextToggleAiError!;
    }
    return enabled;
  }

  @override
  Future<void> markReadRest({
    required String conversationId,
    required String lastReadMessageId,
  }) async {
    markReadRestCalls++;
    lastMarkedReadRestId = lastReadMessageId;
  }

  @override
  Future<String?> getCurrentUserId() async => currentUserId;

  @override
  void clearUserCache() {
    clearUserCacheCalls++;
  }
}

class FakeChatRealtimeRepository implements ChatRealtimeRepository {
  final StreamController<ChatConnectionStatus> _statusController =
      StreamController<ChatConnectionStatus>.broadcast();
  final StreamController<ChatRealtimeEvent> _eventsController =
      StreamController<ChatRealtimeEvent>.broadcast();

  ChatConnectionStatus _status = ChatConnectionStatus.disconnected;
  ChatJoinResult joinResult = const ChatJoinResult(joined: true);
  Future<ChatSendAck> Function({
    required String conversationId,
    required String clientMessageId,
    required String body,
  })? customSendMessage;

  int connectCalls = 0;
  int disconnectCalls = 0;
  int joinCalls = 0;
  int leaveCalls = 0;
  int sendMessageCalls = 0;
  String? lastWsReplyToMessageId;
  final List<bool> typingEvents = <bool>[];
  final List<String> markReadMessageIds = <String>[];

  @override
  ChatConnectionStatus get connectionStatus => _status;

  @override
  Stream<ChatConnectionStatus> get connectionStatusStream =>
      _statusController.stream;

  @override
  Stream<ChatRealtimeEvent> get eventsStream => _eventsController.stream;

  void setStatus(ChatConnectionStatus next) {
    _status = next;
    if (!_statusController.isClosed) {
      _statusController.add(next);
    }
  }

  void emitServerEvent(ChatRealtimeEvent event) {
    if (!_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  @override
  Future<void> connect() async {
    connectCalls++;
  }

  @override
  Future<ChatJoinResult> joinConversation(String conversationId) async {
    joinCalls++;
    return joinResult;
  }

  @override
  Future<void> leaveConversation(String conversationId) async {
    leaveCalls++;
  }

  @override
  Future<ChatSendAck> sendMessage({
    required String conversationId,
    required String clientMessageId,
    required String body,
    String? replyToMessageId,
  }) async {
    sendMessageCalls++;
    lastWsReplyToMessageId = replyToMessageId;
    if (customSendMessage != null) {
      return customSendMessage!(
        conversationId: conversationId,
        clientMessageId: clientMessageId,
        body: body,
      );
    }
    return ChatSendAck(
      messageId: 'ws-msg-$sendMessageCalls',
      clientMessageId: clientMessageId,
      createdAt: DateTime.utc(2026, 11, 28, 12, 1),
      replyToMessageId: replyToMessageId,
    );
  }

  @override
  void sendTyping({required String conversationId, required bool isTyping}) {
    typingEvents.add(isTyping);
  }

  @override
  void markRead({
    required String conversationId,
    required String lastReadMessageId,
  }) {
    markReadMessageIds.add(lastReadMessageId);
  }

  @override
  void disconnect() {
    disconnectCalls++;
    setStatus(ChatConnectionStatus.disconnected);
  }

  Future<void> dispose() async {
    await _statusController.close();
    await _eventsController.close();
  }
}

ConversationItem makeConversation({
  String conversationId = 'conv-1',
  String matchId = 'match-1',
  bool isReadOnly = false,
  int unreadCount = 0,
  ChatMessage? lastMessage,
  String partnerId = 'partner-1',
  String partnerName = 'Sarah',
}) {
  return ConversationItem(
    conversationId: conversationId,
    matchId: matchId,
    isReadOnly: isReadOnly,
    unreadCount: unreadCount,
    lastMessage: lastMessage,
    lastMessageAt: lastMessage?.createdAt,
    partner: makePartner(userId: partnerId, displayName: partnerName),
  );
}

void main() {
  group('ChatNotifier', () {
    late FakeChatRepository fakeRepo;
    late FakeChatRealtimeRepository fakeRealtime;
    late ProviderContainer container;
    late int cidCounter;

    setUp(() {
      cidCounter = 0;
      fakeRepo = FakeChatRepository();
      fakeRealtime = FakeChatRealtimeRepository();
      container = ProviderContainer(
        overrides: <Override>[
          chatRepositoryProvider.overrideWithValue(fakeRepo),
          chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
          chatClientIdGeneratorProvider.overrideWithValue(
            () => 'cid-${++cidCounter}',
          ),
        ],
      );
    });

    tearDown(() async {
      container.dispose();
      await fakeRealtime.dispose();
    });

    test('loadConversations and loadMoreConversations manage pagination and errors', () async {
      final c1 = makeConversation(
        conversationId: 'conv-1',
        unreadCount: 3,
        lastMessage: makeMessage(
          messageId: 'm-1',
          createdAt: DateTime.utc(2026, 11, 28, 11, 0),
        ),
      );
      final c2 = makeConversation(
        conversationId: 'conv-2',
        partnerId: 'partner-2',
        partnerName: 'David',
        lastMessage: makeMessage(
          messageId: 'm-2',
          conversationId: 'conv-2',
          createdAt: DateTime.utc(2026, 11, 28, 10, 0),
        ),
      );

      fakeRepo.conversationsPage1 = ConversationListPage(
        items: <ConversationItem>[c1],
        pagination: const ChatPagePagination(
          page: 1,
          limit: 1,
          total: 2,
          totalPages: 2,
        ),
      );
      fakeRepo.conversationsPage2 = ConversationListPage(
        items: <ConversationItem>[c2],
        pagination: const ChatPagePagination(
          page: 2,
          limit: 1,
          total: 2,
          totalPages: 2,
        ),
      );

      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.loadConversations();

      var state = container.read(chatNotifierProvider);
      expect(state.conversationsStatus, ChatLoadStatus.ready);
      expect(state.conversations, <ConversationItem>[c1]);
      expect(state.totalUnreadCount, 3);
      expect(state.canLoadMoreConversations, isTrue);

      await notifier.loadMoreConversations();
      state = container.read(chatNotifierProvider);
      expect(state.conversations.length, 2);
      expect(state.canLoadMoreConversations, isFalse);

      fakeRepo.nextConversationsError = const AppFailure.network();
      await notifier.loadConversations();
      state = container.read(chatNotifierProvider);
      expect(state.conversationsStatus, ChatLoadStatus.error);
      expect(state.conversationsFailure, isA<NetworkFailure>());
    });

    test('idempotent insertion via clientMessageId deduplicates WS message arriving before ack and ack before WS', () async {
      fakeRealtime.setStatus(ChatConnectionStatus.connected);
      fakeRepo.initialMessagesPage = const MessageCursorPage(
        items: <ChatMessage>[],
        hasMore: false,
      );

      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.openConversation(
        'conv-1',
        seedConversation: makeConversation(conversationId: 'conv-1'),
      );

      // Case A: WS `chat.message_created` arrives BEFORE `sendMessage` ack completes.
      final ackCompleter1 = Completer<ChatSendAck>();
      fakeRealtime.customSendMessage = ({
        required String conversationId,
        required String clientMessageId,
        required String body,
      }) =>
          ackCompleter1.future;

      final sendFuture1 = notifier.sendMessage('Premier envoi');
      // Optimistic message inserted immediately
      expect(container.read(chatNotifierProvider).messages.length, 1);
      expect(
        container.read(chatNotifierProvider).messages.single.isPending,
        isTrue,
      );

      // Server broadcasts `chat.message_created` with same clientMessageId before ack
      fakeRealtime.emitServerEvent(
        ChatMessageCreatedRealtimeEvent(
          message: makeMessage(
            messageId: 'srv-101',
            conversationId: 'conv-1',
            senderId: 'user-me',
            body: 'Premier envoi',
            createdAt: DateTime.utc(2026, 11, 28, 12, 0),
            clientMessageId: 'cid-1',
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      ackCompleter1.complete(
        ChatSendAck(
          messageId: 'srv-101',
          clientMessageId: 'cid-1',
          createdAt: DateTime.utc(2026, 11, 28, 12, 0),
        ),
      );
      expect(await sendFuture1, isTrue);

      var messages = container.read(chatNotifierProvider).messages;
      expect(messages.length, 1);
      expect(messages.single.messageId, 'srv-101');
      expect(messages.single.clientMessageId, 'cid-1');
      expect(messages.single.deliveryStatus, ChatDeliveryStatus.sent);

      // Case B: Ack completes first, then duplicate WS `chat.message_created` arrives.
      fakeRealtime.customSendMessage = ({
        required String conversationId,
        required String clientMessageId,
        required String body,
      }) async =>
          ChatSendAck(
            messageId: 'srv-102',
            clientMessageId: clientMessageId,
            createdAt: DateTime.utc(2026, 11, 28, 12, 1),
          );

      expect(await notifier.sendMessage('Deuxième envoi'), isTrue);
      fakeRealtime.emitServerEvent(
        ChatMessageCreatedRealtimeEvent(
          message: makeMessage(
            messageId: 'srv-102',
            conversationId: 'conv-1',
            senderId: 'user-me',
            body: 'Deuxième envoi',
            createdAt: DateTime.utc(2026, 11, 28, 12, 1),
            clientMessageId: 'cid-2',
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      messages = container.read(chatNotifierProvider).messages;
      expect(messages.length, 2);
      expect(messages.map((m) => m.messageId).toList(), <String>[
        'srv-101',
        'srv-102',
      ]);
    });

    test('ascending cursor pagination loads older messages cleanly without duplicates', () async {
      final m1 = makeMessage(
        messageId: 'm-1',
        senderId: 'partner-1',
        body: 'Plus ancien',
        createdAt: DateTime.utc(2026, 11, 28, 9, 0),
      );
      final m2 = makeMessage(
        messageId: 'm-2',
        senderId: 'user-me',
        body: 'Milieu',
        createdAt: DateTime.utc(2026, 11, 28, 10, 0),
      );
      final m3 = makeMessage(
        messageId: 'm-3',
        senderId: 'partner-1',
        body: 'Récent',
        createdAt: DateTime.utc(2026, 11, 28, 11, 0),
      );

      fakeRepo.initialMessagesPage = MessageCursorPage(
        items: <ChatMessage>[m2, m3],
        nextCursor: 'cursor-page-2',
        hasMore: true,
      );
      fakeRepo.messagePagesByCursor['cursor-page-2'] = MessageCursorPage(
        items: <ChatMessage>[m1, m2], // overlapping m2 deduplicated
        nextCursor: null,
        hasMore: false,
      );

      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.openConversation(
        'conv-1',
        seedConversation: makeConversation(conversationId: 'conv-1'),
      );

      var state = container.read(chatNotifierProvider);
      expect(state.messages.map((m) => m.messageId).toList(), <String>[
        'm-2',
        'm-3',
      ]);
      expect(state.hasMoreMessages, isTrue);

      await notifier.loadOlderMessages();
      state = container.read(chatNotifierProvider);
      expect(fakeRepo.lastMessagesCursor, 'cursor-page-2');
      expect(state.messages.map((m) => m.messageId).toList(), <String>[
        'm-1',
        'm-2',
        'm-3',
      ]);
      expect(state.hasMoreMessages, isFalse);

      // No-op when hasMoreMessages is false
      await notifier.loadOlderMessages();
      expect(fakeRepo.listMessagesCalls, 2);
    });

    test('WS/REST fallback uses POST /messages when disconnected or on WS timeout, and blocks fallback on ApiFailure', () async {
      fakeRepo.initialMessagesPage = const MessageCursorPage(
        items: <ChatMessage>[],
        hasMore: false,
      );
      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.openConversation(
        'conv-1',
        seedConversation: makeConversation(conversationId: 'conv-1'),
      );

      // 1. Disconnected -> immediate REST fallback
      expect(
        container.read(chatNotifierProvider).connectionStatus,
        ChatConnectionStatus.disconnected,
      );
      expect(await notifier.sendMessage('Via REST'), isTrue);
      expect(fakeRepo.sendMessageRestCalls, 1);
      expect(fakeRealtime.sendMessageCalls, 0);
      expect(fakeRepo.lastRestSentClientId, 'cid-1');
      expect(
        container.read(chatNotifierProvider).messages.single.messageId,
        'rest-msg-1',
      );

      // 2. Connected, but WS times out -> REST fallback
      fakeRealtime.setStatus(ChatConnectionStatus.connected);
      await Future<void>.delayed(Duration.zero);
      fakeRealtime.customSendMessage = ({
        required String conversationId,
        required String clientMessageId,
        required String body,
      }) async =>
          throw const AppFailure.timeout();

      expect(await notifier.sendMessage('Timeout WS -> REST'), isTrue);
      expect(fakeRealtime.sendMessageCalls, 1);
      expect(fakeRepo.sendMessageRestCalls, 2);

      // 3. Connected, WS returns ApiFailure(USER_BLOCKED) -> NO REST fallback, sets isReadOnly = true
      fakeRealtime.customSendMessage = ({
        required String conversationId,
        required String clientMessageId,
        required String body,
      }) async =>
          throw const AppFailure.api(
            code: ApiErrorCode.userBlocked,
            rawCode: 'USER_BLOCKED',
            statusCode: 403,
          );

      expect(await notifier.sendMessage('Bloqué'), isFalse);
      expect(fakeRepo.sendMessageRestCalls, 2);
      final state = container.read(chatNotifierProvider);
      expect(state.isReadOnly, isTrue);
      expect(state.sendFailure, isA<ApiFailure>());
      expect(state.messages.last.isFailed, isTrue);
    });

    test('retryMessage preserves original clientMessageId and isReadOnly disables sending', () async {
      fakeRepo.initialMessagesPage = const MessageCursorPage(
        items: <ChatMessage>[],
        hasMore: false,
      );
      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.openConversation(
        'conv-1',
        seedConversation: makeConversation(conversationId: 'conv-1'),
      );

      fakeRepo.nextSendError = const AppFailure.network();
      expect(await notifier.sendMessage('Hors ligne'), isFalse);
      expect(
        container.read(chatNotifierProvider).messages.single.isFailed,
        isTrue,
      );

      fakeRepo.nextSendError = null;
      expect(await notifier.retryMessage('cid-1'), isTrue);
      expect(fakeRepo.lastRestSentClientId, 'cid-1');
      expect(
        container.read(chatNotifierProvider).messages.single.deliveryStatus,
        ChatDeliveryStatus.sent,
      );

      // Read-only conversation blocks sendMessage and onComposerChanged
      await notifier.openConversation(
        'conv-ro',
        seedConversation: makeConversation(
          conversationId: 'conv-ro',
          isReadOnly: true,
        ),
      );
      fakeRealtime.setStatus(ChatConnectionStatus.connected);
      await Future<void>.delayed(Duration.zero);

      notifier.onComposerChanged('Tentative');
      expect(fakeRealtime.typingEvents, isEmpty);
      expect(await notifier.sendMessage('Interdit'), isFalse);
      expect(fakeRealtime.sendMessageCalls, 0);
      expect(fakeRepo.sendMessageRestCalls, 2);
    });

    test('typing indicator, mark_read and chat.messages_read realtime events work end-to-end', () async {
      fakeRealtime.setStatus(ChatConnectionStatus.connected);
      final partnerMsg = makeMessage(
        messageId: 'm-partner-1',
        senderId: 'partner-1',
        body: 'Salut !',
        createdAt: DateTime.utc(2026, 11, 28, 10, 0),
      );
      final myMsg = makeMessage(
        messageId: 'm-me-1',
        senderId: 'user-me',
        body: 'Coucou !',
        createdAt: DateTime.utc(2026, 11, 28, 10, 1),
      );

      fakeRepo.initialMessagesPage = MessageCursorPage(
        items: <ChatMessage>[partnerMsg, myMsg],
        hasMore: false,
      );

      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.openConversation(
        'conv-1',
        seedConversation: makeConversation(
          conversationId: 'conv-1',
          unreadCount: 1,
        ),
      );

      // Automatically marks latest partner message as read over WS & clears unreadCount
      expect(fakeRealtime.markReadMessageIds, <String>['m-partner-1']);
      expect(container.read(chatNotifierProvider).activeConversation?.unreadCount, 0);

      // Local typing emits true then false when cleared
      notifier.onComposerChanged('Bon');
      notifier.onComposerChanged('');
      expect(fakeRealtime.typingEvents, <bool>[true, false]);

      // Partner typing indicator
      fakeRealtime.emitServerEvent(
        const ChatTypingRealtimeEvent(
          conversationId: 'conv-1',
          userId: 'partner-1',
          isTyping: true,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(container.read(chatNotifierProvider).isPartnerTyping, isTrue);

      // Partner reads our message
      final readAt = DateTime.utc(2026, 11, 28, 10, 5);
      fakeRealtime.emitServerEvent(
        ChatMessagesReadRealtimeEvent(
          conversationId: 'conv-1',
          readerId: 'partner-1',
          lastReadMessageId: 'm-me-1',
          readAt: readAt,
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(
        container.read(chatNotifierProvider).messages.last.readAt,
        readAt,
      );

      // Incoming partner message clears typing and updates unread on non-active conversation
      fakeRealtime.emitServerEvent(
        ChatMessageCreatedRealtimeEvent(
          message: makeMessage(
            messageId: 'm-partner-2',
            senderId: 'partner-1',
            body: 'Tu es là ?',
            createdAt: DateTime.utc(2026, 11, 28, 10, 6),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(container.read(chatNotifierProvider).isPartnerTyping, isFalse);
      expect(fakeRealtime.markReadMessageIds.last, 'm-partner-2');

      notifier.closeConversation();
      expect(container.read(chatNotifierProvider).activeConversationId, isNull);
    });

    test('authSessionProvider transition to false disconnects socket, clears user cache, and resets ChatState', () async {
      container.read(authSessionProvider.notifier).setAuthenticated(true);
      fakeRealtime.setStatus(ChatConnectionStatus.connected);
      fakeRepo.conversationsPage1 = ConversationListPage(
        items: <ConversationItem>[
          makeConversation(conversationId: 'conv-1', unreadCount: 2),
        ],
        pagination: const ChatPagePagination(
          page: 1,
          limit: 20,
          total: 1,
          totalPages: 1,
        ),
      );
      fakeRepo.initialMessagesPage = MessageCursorPage(
        items: <ChatMessage>[
          makeMessage(messageId: 'm-1', senderId: 'partner-1'),
        ],
        hasMore: false,
      );

      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.loadConversations();
      await notifier.openConversation('conv-1');
      expect(container.read(chatNotifierProvider).messages.length, 1);

      // Logout / session revocation -> purges ChatState, socket & user cache
      container.read(authSessionProvider.notifier).setAuthenticated(false);
      await Future<void>.delayed(Duration.zero);

      final purged = container.read(chatNotifierProvider);
      expect(purged.conversations, isEmpty);
      expect(purged.messages, isEmpty);
      expect(purged.activeConversationId, isNull);
      expect(purged.currentUserId, isNull);
      expect(purged.conversationsStatus, ChatLoadStatus.initial);
      expect(fakeRealtime.disconnectCalls, 1);
      expect(fakeRepo.clearUserCacheCalls, 1);
    });

    test('openConversation refreshes conversations when active id is absent and preserves unreadCount = 0', () async {
      fakeRepo.conversationsPage1 = ConversationListPage(
        items: <ConversationItem>[
          makeConversation(conversationId: 'conv-1', unreadCount: 1),
        ],
        pagination: const ChatPagePagination(
          page: 1,
          limit: 20,
          total: 1,
          totalPages: 1,
        ),
      );

      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.loadConversations();
      expect(fakeRepo.listConversationsCalls, 1);

      // New match created -> conv-2 is not in state.conversations yet
      fakeRepo.conversationsPage1 = ConversationListPage(
        items: <ConversationItem>[
          makeConversation(conversationId: 'conv-1', unreadCount: 1),
          makeConversation(
            conversationId: 'conv-2',
            partnerId: 'partner-2',
            partnerName: 'David',
            unreadCount: 3,
          ),
        ],
        pagination: const ChatPagePagination(
          page: 1,
          limit: 20,
          total: 2,
          totalPages: 1,
        ),
      );
      fakeRepo.initialMessagesPage = MessageCursorPage(
        items: <ChatMessage>[
          makeMessage(
            messageId: 'm-20',
            conversationId: 'conv-2',
            senderId: 'partner-2',
            body: 'Enchanté !',
          ),
        ],
        hasMore: false,
      );

      await notifier.openConversation('conv-2');
      await Future<void>.delayed(Duration.zero);

      expect(fakeRepo.listConversationsCalls, 2);
      final state = container.read(chatNotifierProvider);
      expect(state.activeConversation?.conversationId, 'conv-2');
      expect(state.activeConversation?.partner.displayName, 'David');
      expect(state.activeConversation?.unreadCount, 0);
    });

    test('startReplyTo, cancelReply, and quote-reply send over WS and REST fallback preserve replyTo', () async {
      final partnerMsg = makeMessage(
        messageId: 'msg-partner-quote',
        conversationId: 'conv-1',
        senderId: 'partner-1',
        body: 'Tu préfères samedi ou dimanche ?',
        createdAt: DateTime.utc(2026, 11, 28, 9, 30),
      );
      fakeRepo.conversationsPage1 = ConversationListPage(
        items: <ConversationItem>[makeConversation(conversationId: 'conv-1')],
        pagination: const ChatPagePagination(
          page: 1,
          limit: 20,
          total: 1,
          totalPages: 1,
        ),
      );
      fakeRepo.initialMessagesPage = MessageCursorPage(
        items: <ChatMessage>[partnerMsg],
        hasMore: false,
      );

      final notifier = container.read(chatNotifierProvider.notifier);
      await notifier.openConversation('conv-1');

      notifier.startReplyTo(partnerMsg);
      expect(container.read(chatNotifierProvider).replyingToMessage, partnerMsg);

      notifier.cancelReply();
      expect(container.read(chatNotifierProvider).replyingToMessage, isNull);

      // Sending over WS transmits replyToMessageId and attaches ChatReplyPreview
      fakeRealtime.setStatus(ChatConnectionStatus.connected);
      notifier.startReplyTo(partnerMsg);
      final wsSent = await notifier.sendMessage('Samedi vers 15h !');
      expect(wsSent, isTrue);
      expect(container.read(chatNotifierProvider).replyingToMessage, isNull);
      expect(fakeRealtime.lastWsReplyToMessageId, partnerMsg.messageId);
      final wsMsg = container.read(chatNotifierProvider).messages.last;
      expect(wsMsg.replyToMessageId, partnerMsg.messageId);
      expect(wsMsg.replyTo?.body, partnerMsg.body);

      // Disconnected REST send + failure retry also preserve replyToMessageId & replyTo
      fakeRealtime.setStatus(ChatConnectionStatus.disconnected);
      notifier.startReplyTo(partnerMsg);
      fakeRepo.nextSendError = const AppFailure.timeout();
      final failedRest = await notifier.sendMessage('Disons 16h plutôt');
      expect(failedRest, isFalse);
      final failedMsg = container.read(chatNotifierProvider).messages.last;
      expect(failedMsg.isFailed, isTrue);
      expect(failedMsg.replyToMessageId, partnerMsg.messageId);

      fakeRepo.nextSendError = null;
      final retried = await notifier.retryMessage(failedMsg.clientMessageId!);
      expect(retried, isTrue);
      expect(fakeRepo.lastRestReplyToMessageId, partnerMsg.messageId);
      expect(
        container.read(chatNotifierProvider).messages.last.replyTo?.messageId,
        partnerMsg.messageId,
      );
    });
  });
}
