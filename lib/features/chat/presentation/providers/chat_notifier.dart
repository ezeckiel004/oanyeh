import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../app/router/app_router.dart';
import '../../../../core/error/app_failure.dart';
import '../../data/chat_data_providers.dart';
import '../../domain/entities/chat_enums.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/chat_policy.dart';
import '../../domain/entities/chat_realtime_events.dart';
import '../../domain/entities/conversation_item.dart';
import '../../domain/repositories/chat_realtime_repository.dart';
import '../../domain/repositories/chat_repository.dart';

enum ChatLoadStatus { initial, loading, ready, error }

/// Generates client-side idempotency UUIDs (`clientMessageId`). Overridable in tests.
final chatClientIdGeneratorProvider = Provider<String Function()>(
  (Ref ref) => () => const Uuid().v4(),
);

/// Presentation state for conversations list and active realtime chat thread (F6).
class ChatState {
  const ChatState({
    this.conversationsStatus = ChatLoadStatus.initial,
    this.conversations = const <ConversationItem>[],
    this.conversationsPagination,
    this.isLoadingMoreConversations = false,
    this.conversationsFailure,
    this.activeConversationId,
    this.threadStatus = ChatLoadStatus.initial,
    this.messages = const <ChatMessage>[],
    this.nextCursor,
    this.hasMoreMessages = false,
    this.isLoadingOlderMessages = false,
    this.isSendingMessage = false,
    this.isPartnerTyping = false,
    this.isAiThinking = false,
    this.isTogglingAiCompanion = false,
    this.activeThreadIsReadOnly = false,
    this.replyingToMessage,
    this.connectionStatus = ChatConnectionStatus.disconnected,
    this.currentUserId,
    this.threadFailure,
    this.sendFailure,
  });

  final ChatLoadStatus conversationsStatus;
  final List<ConversationItem> conversations;
  final ChatPagePagination? conversationsPagination;
  final bool isLoadingMoreConversations;
  final AppFailure? conversationsFailure;

  final String? activeConversationId;
  final ChatLoadStatus threadStatus;
  final List<ChatMessage> messages;
  final String? nextCursor;
  final bool hasMoreMessages;
  final bool isLoadingOlderMessages;
  final bool isSendingMessage;
  final bool isPartnerTyping;
  final bool isAiThinking;
  final bool isTogglingAiCompanion;
  final bool activeThreadIsReadOnly;
  final ChatMessage? replyingToMessage;
  final ChatConnectionStatus connectionStatus;
  final String? currentUserId;
  final AppFailure? threadFailure;
  final AppFailure? sendFailure;

  bool get isLoadingConversations =>
      conversationsStatus == ChatLoadStatus.loading;

  bool get isLoadingThread => threadStatus == ChatLoadStatus.loading;

  bool get canLoadMoreConversations =>
      conversationsPagination?.hasNextPage ?? false;

  int get totalUnreadCount => conversations.fold<int>(
        0,
        (int sum, ConversationItem item) => sum + item.unreadCount,
      );

  ConversationItem? get activeConversation {
    final id = activeConversationId;
    if (id == null) {
      return null;
    }
    for (final item in conversations) {
      if (item.conversationId == id) {
        return item;
      }
    }
    return null;
  }

  bool get isReadOnly =>
      activeThreadIsReadOnly || (activeConversation?.isReadOnly ?? false);

  bool get aiCompanionEnabled =>
      activeConversation?.aiCompanionEnabled ?? true;

  ChatState copyWith({
    ChatLoadStatus? conversationsStatus,
    List<ConversationItem>? conversations,
    ChatPagePagination? conversationsPagination,
    bool clearConversationsPagination = false,
    bool? isLoadingMoreConversations,
    AppFailure? conversationsFailure,
    bool clearConversationsFailure = false,
    String? activeConversationId,
    bool clearActiveConversationId = false,
    ChatLoadStatus? threadStatus,
    List<ChatMessage>? messages,
    String? nextCursor,
    bool clearNextCursor = false,
    bool? hasMoreMessages,
    bool? isLoadingOlderMessages,
    bool? isSendingMessage,
    bool? isPartnerTyping,
    bool? isAiThinking,
    bool? isTogglingAiCompanion,
    bool? activeThreadIsReadOnly,
    ChatMessage? replyingToMessage,
    bool clearReplyingToMessage = false,
    ChatConnectionStatus? connectionStatus,
    String? currentUserId,
    bool clearCurrentUserId = false,
    AppFailure? threadFailure,
    bool clearThreadFailure = false,
    AppFailure? sendFailure,
    bool clearSendFailure = false,
  }) {
    return ChatState(
      conversationsStatus: conversationsStatus ?? this.conversationsStatus,
      conversations: conversations ?? this.conversations,
      conversationsPagination: clearConversationsPagination
          ? null
          : (conversationsPagination ?? this.conversationsPagination),
      isLoadingMoreConversations:
          isLoadingMoreConversations ?? this.isLoadingMoreConversations,
      conversationsFailure: clearConversationsFailure
          ? null
          : (conversationsFailure ?? this.conversationsFailure),
      activeConversationId: clearActiveConversationId
          ? null
          : (activeConversationId ?? this.activeConversationId),
      threadStatus: threadStatus ?? this.threadStatus,
      messages: messages ?? this.messages,
      nextCursor: clearNextCursor ? null : (nextCursor ?? this.nextCursor),
      hasMoreMessages: hasMoreMessages ?? this.hasMoreMessages,
      isLoadingOlderMessages:
          isLoadingOlderMessages ?? this.isLoadingOlderMessages,
      isSendingMessage: isSendingMessage ?? this.isSendingMessage,
      isPartnerTyping: isPartnerTyping ?? this.isPartnerTyping,
      isAiThinking: isAiThinking ?? this.isAiThinking,
      isTogglingAiCompanion:
          isTogglingAiCompanion ?? this.isTogglingAiCompanion,
      activeThreadIsReadOnly:
          activeThreadIsReadOnly ?? this.activeThreadIsReadOnly,
      replyingToMessage: clearReplyingToMessage
          ? null
          : (replyingToMessage ?? this.replyingToMessage),
      connectionStatus: connectionStatus ?? this.connectionStatus,
      currentUserId:
          clearCurrentUserId ? null : (currentUserId ?? this.currentUserId),
      threadFailure:
          clearThreadFailure ? null : (threadFailure ?? this.threadFailure),
      sendFailure: clearSendFailure ? null : (sendFailure ?? this.sendFailure),
    );
  }
}

/// Manages conversations list, cursor pagination, realtime `/realtime` events,
/// typing indicator, read receipts, idempotent `clientMessageId` insertion,
/// REST fallback when disconnected, and `isReadOnly` enforcement (F6).
class ChatNotifier extends Notifier<ChatState> {
  ChatRepository get _repository => ref.read(chatRepositoryProvider);
  ChatRealtimeRepository get _realtime =>
      ref.read(chatRealtimeRepositoryProvider);
  String Function() get _nextClientId =>
      ref.read(chatClientIdGeneratorProvider);

  StreamSubscription<ChatConnectionStatus>? _statusSubscription;
  StreamSubscription<ChatRealtimeEvent>? _eventsSubscription;
  Timer? _localTypingIdleTimer;
  Timer? _remoteTypingExpiryTimer;
  bool _realtimeInitialized = false;
  bool _isLocalTyping = false;
  int _conversationsGeneration = 0;
  int _threadGeneration = 0;
  final Map<String, String> _lastMarkedReadByConv = <String, String>{};

  @override
  ChatState build() {
    ref.listen<bool>(authSessionProvider, (bool? previous, bool next) {
      if (!next) {
        _handleSessionEnded();
      }
    });
    ref.onDispose(_disposeResources);
    return const ChatState();
  }

  void _handleSessionEnded() {
    _conversationsGeneration++;
    _threadGeneration++;
    _lastMarkedReadByConv.clear();
    _isLocalTyping = false;
    _disposeResources();
    _realtime.disconnect();
    _repository.clearUserCache();
    state = const ChatState();
  }

  void _disposeResources() {
    _localTypingIdleTimer?.cancel();
    _remoteTypingExpiryTimer?.cancel();
    unawaited(_statusSubscription?.cancel());
    unawaited(_eventsSubscription?.cancel());
    _statusSubscription = null;
    _eventsSubscription = null;
    _realtimeInitialized = false;
  }

  void clearFeedback() {
    state = state.copyWith(
      clearConversationsFailure: true,
      clearThreadFailure: true,
      clearSendFailure: true,
    );
  }

  Future<void> _ensureRealtimeConnected() async {
    if (!_realtimeInitialized) {
      _realtimeInitialized = true;
      _statusSubscription = _realtime.connectionStatusStream.listen(
        _handleConnectionStatusChanged,
      );
      _eventsSubscription = _realtime.eventsStream.listen(
        _handleRealtimeEvent,
      );
      state = state.copyWith(connectionStatus: _realtime.connectionStatus);
    }

    if (_realtime.connectionStatus == ChatConnectionStatus.disconnected) {
      await _realtime.connect();
      state = state.copyWith(connectionStatus: _realtime.connectionStatus);
    }
  }

  void _handleConnectionStatusChanged(ChatConnectionStatus status) {
    state = state.copyWith(connectionStatus: status);
    final activeId = state.activeConversationId;
    if (status == ChatConnectionStatus.connected && activeId != null) {
      unawaited(_joinConversationRoom(activeId));
    }
  }

  Future<void> _joinConversationRoom(String conversationId) async {
    final result = await _realtime.joinConversation(conversationId);
    if (state.activeConversationId != conversationId) {
      return;
    }
    if (!result.joined &&
        (result.errorCode == 'USER_BLOCKED' ||
            result.errorCode == 'FORBIDDEN')) {
      _markConversationReadOnly(conversationId);
    }
  }

  Future<void> loadConversations({bool silent = false}) async {
    final generation = ++_conversationsGeneration;
    if (!silent) {
      state = state.copyWith(
        conversationsStatus: ChatLoadStatus.loading,
        isLoadingMoreConversations: false,
        clearConversationsFailure: true,
      );
    }

    unawaited(_ensureRealtimeConnected());

    try {
      final userIdFuture = _resolveCurrentUserId();
      final page = await _repository.listConversations(
        page: 1,
        limit: ChatPolicy.defaultConversationsPageSize,
      );
      final resolvedUserId = await userIdFuture;
      if (generation != _conversationsGeneration) {
        return;
      }

      final activeId = state.activeConversationId;
      final normalizedItems = (activeId != null &&
              (state.threadStatus == ChatLoadStatus.ready ||
                  _lastMarkedReadByConv.containsKey(activeId)))
          ? _resetConversationUnreadCount(page.items, activeId)
          : page.items;
      final activeItem = activeId == null
          ? null
          : _findConversation(normalizedItems, activeId);

      state = state.copyWith(
        conversationsStatus: ChatLoadStatus.ready,
        conversations: normalizedItems,
        conversationsPagination: page.pagination,
        isLoadingMoreConversations: false,
        clearConversationsFailure: true,
        currentUserId: resolvedUserId ?? state.currentUserId,
        activeThreadIsReadOnly:
            activeItem?.isReadOnly ?? state.activeThreadIsReadOnly,
      );
    } on AppFailure catch (failure) {
      if (generation != _conversationsGeneration) {
        return;
      }
      if (!silent) {
        state = state.copyWith(
          conversationsStatus: ChatLoadStatus.error,
          isLoadingMoreConversations: false,
          conversationsFailure: failure,
        );
      }
    }
  }

  Future<void> loadMoreConversations() async {
    final pagination = state.conversationsPagination;
    if (state.isLoadingMoreConversations ||
        pagination == null ||
        !pagination.hasNextPage) {
      return;
    }

    final generation = _conversationsGeneration;
    state = state.copyWith(
      isLoadingMoreConversations: true,
      clearConversationsFailure: true,
    );

    try {
      final nextPage = await _repository.listConversations(
        page: pagination.page + 1,
        limit: pagination.limit,
      );
      if (generation != _conversationsGeneration) {
        return;
      }

      final byId = <String, ConversationItem>{
        for (final item in state.conversations) item.conversationId: item,
        for (final item in nextPage.items) item.conversationId: item,
      };
      state = state.copyWith(
        conversations: ChatPolicy.sortConversations(byId.values),
        conversationsPagination: nextPage.pagination,
        isLoadingMoreConversations: false,
      );
    } on AppFailure catch (failure) {
      if (generation != _conversationsGeneration) {
        return;
      }
      state = state.copyWith(
        isLoadingMoreConversations: false,
        conversationsFailure: failure,
      );
    }
  }

  Future<void> openConversation(
    String conversationId, {
    ConversationItem? seedConversation,
  }) async {
    final previousId = state.activeConversationId;
    if (previousId != null && previousId != conversationId) {
      _stopLocalTyping(conversationId: previousId);
      unawaited(_realtime.leaveConversation(previousId));
    }

    final generation = ++_threadGeneration;
    _remoteTypingExpiryTimer?.cancel();
    _isLocalTyping = false;

    var conversations = state.conversations;
    if (seedConversation != null &&
        _findConversation(conversations, conversationId) == null) {
      conversations = ChatPolicy.sortConversations(<ConversationItem>[
        ...conversations,
        seedConversation,
      ]);
    }
    final existingConv = _findConversation(conversations, conversationId);

    state = state.copyWith(
      conversations: conversations,
      activeConversationId: conversationId,
      threadStatus: ChatLoadStatus.loading,
      messages: const <ChatMessage>[],
      clearNextCursor: true,
      hasMoreMessages: false,
      isLoadingOlderMessages: false,
      isSendingMessage: false,
      isPartnerTyping: false,
      isAiThinking: false,
      isTogglingAiCompanion: false,
      activeThreadIsReadOnly: existingConv?.isReadOnly ?? false,
      clearReplyingToMessage: true,
      clearThreadFailure: true,
      clearSendFailure: true,
    );

    await _ensureRealtimeConnected();
    if (_realtime.connectionStatus == ChatConnectionStatus.connected) {
      unawaited(_joinConversationRoom(conversationId));
    }

    try {
      final userIdFuture = _resolveCurrentUserId();
      final page = await _repository.listMessages(
        conversationId: conversationId,
        limit: ChatPolicy.defaultMessagesPageSize,
      );
      final resolvedUserId = await userIdFuture;
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return;
      }

      final mergedMessages = ChatPolicy.mergeMessagesIdempotently(
        existing: state.messages,
        incoming: page.items,
      );

      final updatedConversations = page.aiCompanionEnabled == null
          ? state.conversations
          : state.conversations
              .map(
                (ConversationItem c) => c.conversationId == conversationId
                    ? c.copyWith(aiCompanionEnabled: page.aiCompanionEnabled)
                    : c,
              )
              .toList(growable: false);

      state = state.copyWith(
        conversations: updatedConversations,
        threadStatus: ChatLoadStatus.ready,
        messages: mergedMessages,
        nextCursor: page.nextCursor,
        hasMoreMessages: page.hasMore,
        currentUserId: resolvedUserId ?? state.currentUserId,
        clearThreadFailure: true,
      );

      // If opened via deep link or after a new match without metadata in cache,
      // refresh conversations silently while preserving unreadCount = 0 on active thread.
      if (_findConversation(state.conversations, conversationId) == null) {
        unawaited(loadConversations(silent: true));
      }

      await _markLatestPartnerMessageAsRead(conversationId);
    } on AppFailure catch (failure) {
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return;
      }
      if (failure is ApiFailure &&
          (failure.code == ApiErrorCode.userBlocked ||
              failure.code == ApiErrorCode.forbidden)) {
        _markConversationReadOnly(conversationId);
      }
      state = state.copyWith(
        threadStatus: ChatLoadStatus.error,
        threadFailure: failure,
      );
    }
  }

  void closeConversation() {
    final activeId = state.activeConversationId;
    if (activeId == null) {
      return;
    }
    _stopLocalTyping(conversationId: activeId);
    _remoteTypingExpiryTimer?.cancel();
    unawaited(_realtime.leaveConversation(activeId));
    _threadGeneration++;
    state = state.copyWith(
      clearActiveConversationId: true,
      clearReplyingToMessage: true,
      threadStatus: ChatLoadStatus.initial,
      messages: const <ChatMessage>[],
      clearNextCursor: true,
      hasMoreMessages: false,
      isLoadingOlderMessages: false,
      isPartnerTyping: false,
      activeThreadIsReadOnly: false,
      clearThreadFailure: true,
      clearSendFailure: true,
    );
  }

  /// Ascending cursor pagination: fetches older messages using `nextCursor`
  /// and merges them idempotently before existing messages.
  Future<void> loadOlderMessages() async {
    final conversationId = state.activeConversationId;
    final cursor = state.nextCursor;
    if (conversationId == null ||
        state.isLoadingOlderMessages ||
        !state.hasMoreMessages ||
        cursor == null ||
        cursor.isEmpty) {
      return;
    }

    final generation = _threadGeneration;
    state = state.copyWith(
      isLoadingOlderMessages: true,
      clearThreadFailure: true,
    );

    try {
      final page = await _repository.listMessages(
        conversationId: conversationId,
        cursor: cursor,
        limit: ChatPolicy.defaultMessagesPageSize,
      );
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return;
      }

      final merged = ChatPolicy.mergeMessagesIdempotently(
        existing: state.messages,
        incoming: page.items,
      );
      state = state.copyWith(
        messages: merged,
        nextCursor: page.nextCursor,
        hasMoreMessages: page.hasMore,
        isLoadingOlderMessages: false,
      );
    } on AppFailure catch (failure) {
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return;
      }
      state = state.copyWith(
        isLoadingOlderMessages: false,
        threadFailure: failure,
      );
    }
  }

  void onComposerChanged(String rawText) {
    final conversationId = state.activeConversationId;
    if (conversationId == null || state.isReadOnly) {
      return;
    }
    if (_realtime.connectionStatus != ChatConnectionStatus.connected) {
      return;
    }

    final hasText = rawText.trim().isNotEmpty;
    if (!hasText) {
      _stopLocalTyping(conversationId: conversationId);
      return;
    }

    if (!_isLocalTyping) {
      _isLocalTyping = true;
      _realtime.sendTyping(conversationId: conversationId, isTyping: true);
    }

    _localTypingIdleTimer?.cancel();
    _localTypingIdleTimer = Timer(ChatPolicy.typingIdleDuration, () {
      _stopLocalTyping(conversationId: conversationId);
    });
  }

  void startReplyTo(ChatMessage message) {
    if (state.isReadOnly ||
        message.isPending ||
        message.isFailed ||
        message.messageId.startsWith('local-')) {
      return;
    }
    state = state.copyWith(replyingToMessage: message);
  }

  void cancelReply() {
    if (state.replyingToMessage == null) {
      return;
    }
    state = state.copyWith(clearReplyingToMessage: true);
  }

  /// Sends a text message over Socket.IO (`chat.send_message`) when connected,
  /// or falls back to REST (`POST /messages`) when disconnected or on socket
  /// transport failure, using `clientMessageId` for idempotent insertion.
  Future<bool> sendMessage(String rawBody) async {
    final conversationId = state.activeConversationId;
    if (conversationId == null || state.isReadOnly) {
      return false;
    }

    final body = ChatPolicy.trimBody(rawBody);
    if (body.isEmpty) {
      return false;
    }
    if (!ChatPolicy.isValidMessageBody(body)) {
      state = state.copyWith(
        sendFailure: const AppFailure.api(
          code: ApiErrorCode.validationError,
          rawCode: 'VALIDATION_ERROR',
          statusCode: 400,
        ),
      );
      return false;
    }

    final replyTarget = state.replyingToMessage;
    final clientMessageId = _nextClientId();
    return _sendWithClientMessageId(
      conversationId: conversationId,
      clientMessageId: clientMessageId,
      body: body,
      replyToMessageId: replyTarget?.messageId,
      replyTo: replyTarget?.toReplyPreview(),
    );
  }

  /// Retries a failed message preserving its original [clientMessageId].
  Future<bool> retryMessage(String clientMessageId) async {
    final conversationId = state.activeConversationId;
    if (conversationId == null || state.isReadOnly) {
      return false;
    }

    ChatMessage? failed;
    for (final msg in state.messages) {
      if (msg.clientMessageId == clientMessageId && msg.isFailed) {
        failed = msg;
        break;
      }
    }
    if (failed == null) {
      return false;
    }

    return _sendWithClientMessageId(
      conversationId: conversationId,
      clientMessageId: clientMessageId,
      body: failed.body,
      replyToMessageId: failed.replyToMessageId,
      replyTo: failed.replyTo,
    );
  }

  Future<bool> _sendWithClientMessageId({
    required String conversationId,
    required String clientMessageId,
    required String body,
    String? replyToMessageId,
    ChatReplyPreview? replyTo,
  }) async {
    _stopLocalTyping(conversationId: conversationId);

    final optimistic = ChatMessage(
      messageId: 'local-$clientMessageId',
      conversationId: conversationId,
      senderId: state.currentUserId ?? '',
      replyToMessageId: replyToMessageId,
      replyTo: replyTo,
      body: body,
      createdAt: DateTime.now().toUtc(),
      clientMessageId: clientMessageId,
      deliveryStatus: ChatDeliveryStatus.sending,
    );

    state = state.copyWith(
      isSendingMessage: true,
      clearReplyingToMessage: true,
      clearSendFailure: true,
      messages: ChatPolicy.mergeMessagesIdempotently(
        existing: state.messages,
        incoming: <ChatMessage>[optimistic],
      ),
    );

    final generation = _threadGeneration;
    try {
      ChatMessage confirmed;
      if (_realtime.connectionStatus == ChatConnectionStatus.connected) {
        try {
          final ack = await _realtime.sendMessage(
            conversationId: conversationId,
            clientMessageId: clientMessageId,
            body: body,
            replyToMessageId: replyToMessageId,
          );
          confirmed = ChatMessage(
            messageId: ack.messageId,
            conversationId: conversationId,
            senderId: state.currentUserId ?? '',
            replyToMessageId: ack.replyToMessageId ?? replyToMessageId,
            replyTo: ack.replyTo ?? replyTo,
            body: body,
            createdAt: ack.createdAt,
            clientMessageId: ack.clientMessageId,
            deliveryStatus: ChatDeliveryStatus.sent,
          );
        } on AppFailure catch (wsFailure) {
          if (wsFailure is ApiFailure) {
            rethrow;
          }
          // Repli REST si le socket s'est déconnecté ou a expiré en cours d'envoi.
          confirmed = await _repository.sendMessageRest(
            conversationId: conversationId,
            body: body,
            clientMessageId: clientMessageId,
            replyToMessageId: replyToMessageId,
          );
        }
      } else {
        // Repli REST immédiat lorsque SocketClient est déconnecté.
        confirmed = await _repository.sendMessageRest(
          conversationId: conversationId,
          body: body,
          clientMessageId: clientMessageId,
          replyToMessageId: replyToMessageId,
        );
      }

      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return true;
      }

      final updatedMessages = ChatPolicy.mergeMessagesIdempotently(
        existing: state.messages,
        incoming: <ChatMessage>[confirmed],
      );
      state = state.copyWith(
        isSendingMessage: false,
        messages: updatedMessages,
        conversations: _updateConversationLastMessage(
          state.conversations,
          confirmed,
          incrementUnread: false,
        ),
        clearSendFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return false;
      }

      if (failure is ApiFailure &&
          (failure.code == ApiErrorCode.userBlocked ||
              failure.code == ApiErrorCode.forbidden)) {
        _markConversationReadOnly(conversationId);
      }

      final markedFailed = state.messages.map((ChatMessage m) {
        if (m.clientMessageId == clientMessageId && m.isPending) {
          return m.copyWith(deliveryStatus: ChatDeliveryStatus.failed);
        }
        return m;
      }).toList(growable: false);

      state = state.copyWith(
        isSendingMessage: false,
        messages: markedFailed,
        sendFailure: failure,
      );
      return false;
    }
  }

  Future<bool> triggerAiPrompt(
    AiChatPromptType promptType, {
    String? customPrompt,
  }) async {
    final conversationId = state.activeConversationId;
    if (conversationId == null || state.isReadOnly || state.isAiThinking) {
      return false;
    }

    final generation = _threadGeneration;
    state = state.copyWith(isAiThinking: true, clearSendFailure: true);

    try {
      final aiMessage = await _repository.triggerAiPrompt(
        conversationId: conversationId,
        promptType: promptType,
        userPrompt: customPrompt,
      );
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return true;
      }

      final updatedMessages = ChatPolicy.mergeMessagesIdempotently(
        existing: state.messages,
        incoming: <ChatMessage>[aiMessage],
      );
      state = state.copyWith(
        isAiThinking: false,
        messages: updatedMessages,
        conversations: _updateConversationLastMessage(
          state.conversations,
          aiMessage,
          incrementUnread: false,
        ),
        clearSendFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return false;
      }
      state = state.copyWith(
        isAiThinking: false,
        sendFailure: failure,
      );
      return false;
    }
  }

  Future<bool> toggleAiCompanion() async {
    final conversationId = state.activeConversationId;
    if (conversationId == null ||
        state.isReadOnly ||
        state.isTogglingAiCompanion) {
      return false;
    }

    final generation = _threadGeneration;
    final nextEnabled = !state.aiCompanionEnabled;
    state = state.copyWith(
      isTogglingAiCompanion: true,
      clearSendFailure: true,
    );

    try {
      final resolvedEnabled = await _repository.toggleAiCompanion(
        conversationId: conversationId,
        enabled: nextEnabled,
      );
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return true;
      }

      final updatedConversations = state.conversations
          .map(
            (ConversationItem c) => c.conversationId == conversationId
                ? c.copyWith(aiCompanionEnabled: resolvedEnabled)
                : c,
          )
          .toList(growable: false);
      state = state.copyWith(
        isTogglingAiCompanion: false,
        conversations: updatedConversations,
        clearSendFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      if (generation != _threadGeneration ||
          state.activeConversationId != conversationId) {
        return false;
      }
      state = state.copyWith(
        isTogglingAiCompanion: false,
        sendFailure: failure,
      );
      return false;
    }
  }

  Future<void> markLatestAsRead() async {
    final activeId = state.activeConversationId;
    if (activeId == null) {
      return;
    }
    await _markLatestPartnerMessageAsRead(activeId);
  }

  Future<void> _markLatestPartnerMessageAsRead(String conversationId) async {
    if (state.activeConversationId != conversationId) {
      return;
    }
    final partnerId = state.activeConversation?.partner.userId;
    final latestPartnerMsg = ChatPolicy.latestPartnerMessage(
      state.messages,
      currentUserId: state.currentUserId,
      partnerUserId: partnerId,
    );
    if (latestPartnerMsg == null) {
      return;
    }

    if (_lastMarkedReadByConv[conversationId] == latestPartnerMsg.messageId) {
      return;
    }
    _lastMarkedReadByConv[conversationId] = latestPartnerMsg.messageId;

    // Zero local unread badge immediately for smooth UX.
    state = state.copyWith(
      conversations: _resetConversationUnreadCount(
        state.conversations,
        conversationId,
      ),
    );

    if (_realtime.connectionStatus == ChatConnectionStatus.connected) {
      _realtime.markRead(
        conversationId: conversationId,
        lastReadMessageId: latestPartnerMsg.messageId,
      );
      return;
    }

    try {
      await _repository.markReadRest(
        conversationId: conversationId,
        lastReadMessageId: latestPartnerMsg.messageId,
      );
    } on AppFailure {
      // Non-blocking best-effort read receipt over REST.
    }
  }

  void _handleRealtimeEvent(ChatRealtimeEvent event) {
    switch (event) {
      case ChatConnectedRealtimeEvent(:final userId):
        if (userId.isNotEmpty) {
          state = state.copyWith(currentUserId: userId);
        }
      case ChatSystemErrorRealtimeEvent(:final errorCode):
        final parsed = ApiErrorCode.fromWireName(errorCode);
        final failure = AppFailure.api(
          code: parsed,
          rawCode: errorCode,
          statusCode: parsed == ApiErrorCode.accountSuspended ? 403 : 401,
        );
        if (parsed == ApiErrorCode.userBlocked &&
            state.activeConversationId != null) {
          _markConversationReadOnly(state.activeConversationId!);
        }
        state = state.copyWith(threadFailure: failure);
      case ChatMessageCreatedRealtimeEvent(:final message):
        _onIncomingMessage(message);
      case ChatMessagesReadRealtimeEvent(
          :final conversationId,
          :final readerId,
          :final lastReadMessageId,
          :final readAt,
        ):
        if (conversationId == state.activeConversationId &&
            readerId != state.currentUserId) {
          final updated = ChatPolicy.applyMessagesRead(
            messages: state.messages,
            lastReadMessageId: lastReadMessageId,
            readAt: readAt,
            currentUserId: state.currentUserId,
            partnerUserId: state.activeConversation?.partner.userId,
          );
          state = state.copyWith(messages: updated);
        }
      case ChatTypingRealtimeEvent(
          :final conversationId,
          :final userId,
          :final isTyping,
        ):
        if (conversationId == state.activeConversationId &&
            userId != state.currentUserId) {
          _remoteTypingExpiryTimer?.cancel();
          state = state.copyWith(isPartnerTyping: isTyping);
          if (isTyping) {
            _remoteTypingExpiryTimer = Timer(
              ChatPolicy.typingRemoteExpiryDuration,
              () {
                if (state.activeConversationId == conversationId &&
                    state.isPartnerTyping) {
                  state = state.copyWith(isPartnerTyping: false);
                }
              },
            );
          }
        }
      case ChatJourneyStatusChangedRealtimeEvent():
        if (state.conversationsStatus == ChatLoadStatus.ready ||
            state.activeConversationId != null) {
          unawaited(loadConversations(silent: true));
        }
      case ChatMatchCreatedRealtimeEvent():
        if (state.conversationsStatus == ChatLoadStatus.ready) {
          unawaited(loadConversations(silent: true));
        }
    }
  }

  void _onIncomingMessage(ChatMessage message) {
    final isActive = message.conversationId == state.activeConversationId;
    final conv = _findConversation(state.conversations, message.conversationId);
    final isOwn = ChatPolicy.isOwnMessage(
      message: message,
      currentUserId: state.currentUserId,
      partnerUserId: conv?.partner.userId,
    );

    if (isActive) {
      final merged = ChatPolicy.mergeMessagesIdempotently(
        existing: state.messages,
        incoming: <ChatMessage>[message],
      );
      final isPartnerMsg = !isOwn && !message.isAiCompanion;
      if (isPartnerMsg) {
        _remoteTypingExpiryTimer?.cancel();
      }
      state = state.copyWith(
        messages: merged,
        isPartnerTyping: isPartnerMsg ? false : state.isPartnerTyping,
        isAiThinking: message.isAiCompanion ? false : state.isAiThinking,
        conversations: _updateConversationLastMessage(
          state.conversations,
          message,
          incrementUnread: false,
        ),
      );
      if (isPartnerMsg) {
        unawaited(_markLatestPartnerMessageAsRead(message.conversationId));
      }
    } else {
      state = state.copyWith(
        conversations: _updateConversationLastMessage(
          state.conversations,
          message,
          incrementUnread: !isOwn,
        ),
      );
    }
  }

  void _stopLocalTyping({required String conversationId}) {
    _localTypingIdleTimer?.cancel();
    _localTypingIdleTimer = null;
    if (_isLocalTyping) {
      _isLocalTyping = false;
      if (_realtime.connectionStatus == ChatConnectionStatus.connected) {
        _realtime.sendTyping(conversationId: conversationId, isTyping: false);
      }
    }
  }

  void _markConversationReadOnly(String conversationId) {
    final updatedConvs = state.conversations
        .map(
          (ConversationItem c) => c.conversationId == conversationId
              ? c.copyWith(isReadOnly: true)
              : c,
        )
        .toList(growable: false);
    state = state.copyWith(
      conversations: updatedConvs,
      activeThreadIsReadOnly:
          state.activeConversationId == conversationId
              ? true
              : state.activeThreadIsReadOnly,
    );
  }

  Future<String?> _resolveCurrentUserId() async {
    if (state.currentUserId != null && state.currentUserId!.isNotEmpty) {
      return state.currentUserId;
    }
    try {
      return await _repository.getCurrentUserId();
    } on AppFailure {
      return null;
    }
  }

  static ConversationItem? _findConversation(
    List<ConversationItem> items,
    String conversationId,
  ) {
    for (final item in items) {
      if (item.conversationId == conversationId) {
        return item;
      }
    }
    return null;
  }

  static List<ConversationItem> _updateConversationLastMessage(
    List<ConversationItem> items,
    ChatMessage message, {
    required bool incrementUnread,
  }) {
    var found = false;
    final updated = items.map((ConversationItem item) {
      if (item.conversationId != message.conversationId) {
        return item;
      }
      found = true;
      final isDuplicateLast =
          item.lastMessage?.messageId == message.messageId;
      return item.copyWith(
        lastMessage: message,
        lastMessageAt: message.createdAt,
        unreadCount: (incrementUnread && !isDuplicateLast)
            ? item.unreadCount + 1
            : item.unreadCount,
      );
    }).toList(growable: false);
    return found ? ChatPolicy.sortConversations(updated) : items;
  }

  static List<ConversationItem> _resetConversationUnreadCount(
    List<ConversationItem> items,
    String conversationId,
  ) {
    return List<ConversationItem>.unmodifiable(
      items.map(
        (ConversationItem item) => item.conversationId == conversationId
            ? item.copyWith(unreadCount: 0)
            : item,
      ),
    );
  }
}

final chatNotifierProvider = NotifierProvider<ChatNotifier, ChatState>(
  ChatNotifier.new,
);
