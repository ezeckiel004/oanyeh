import 'dart:async';

import '../../../../core/error/app_failure.dart';
import '../../../../core/realtime/socket_client.dart';
import '../../domain/entities/chat_enums.dart';
import '../../domain/entities/chat_policy.dart';
import '../../domain/entities/chat_realtime_events.dart';
import '../mappers/chat_mapper.dart';

/// Realtime datasource wrapping [SocketClient] for `/realtime` chat events.
///
/// R7: Never logs tokens, message bodies, or user PII.
class ChatRealtimeDataSource {
  ChatRealtimeDataSource({required this.socketClient}) {
    _statusSubscription = socketClient.statusStream.listen(
      (SocketConnectionStatus status) {
        final mapped = _mapStatus(status);
        if (!_statusController.isClosed) {
          _statusController.add(mapped);
        }
      },
    );
  }

  final SocketClient socketClient;
  final StreamController<ChatConnectionStatus> _statusController =
      StreamController<ChatConnectionStatus>.broadcast();
  final StreamController<ChatRealtimeEvent> _eventsController =
      StreamController<ChatRealtimeEvent>.broadcast();

  StreamSubscription<SocketConnectionStatus>? _statusSubscription;
  bool _listenersAttached = false;

  ChatConnectionStatus get connectionStatus => _mapStatus(socketClient.status);

  Stream<ChatConnectionStatus> get connectionStatusStream =>
      _statusController.stream;

  Stream<ChatRealtimeEvent> get eventsStream => _eventsController.stream;

  Future<void> connect() async {
    if (socketClient.status == SocketConnectionStatus.disconnected) {
      _listenersAttached = false;
      await socketClient.connect();
    }
    _attachListenersIfNeeded();
  }

  Future<ChatJoinResult> joinConversation(String conversationId) async {
    if (connectionStatus != ChatConnectionStatus.connected) {
      return const ChatJoinResult(joined: false, errorCode: 'DISCONNECTED');
    }

    try {
      final rawAck = await socketClient
          .emitWithAck(
            'chat.join_conversation',
            <String, Object?>{'conversationId': conversationId},
          )
          .timeout(ChatPolicy.socketAckTimeout);
      final ack = _asMap(rawAck);
      if (ack == null) {
        return const ChatJoinResult(joined: false, errorCode: 'INVALID_ACK');
      }
      final ok = ack['ok'] == true;
      return ChatJoinResult(
        joined: ok,
        errorCode: ok ? null : ack['errorCode']?.toString(),
      );
    } on TimeoutException {
      return const ChatJoinResult(joined: false, errorCode: 'TIMEOUT');
    }
  }

  Future<void> leaveConversation(String conversationId) async {
    if (connectionStatus != ChatConnectionStatus.connected) {
      return;
    }
    socketClient.emit(
      'chat.leave_conversation',
      <String, Object?>{'conversationId': conversationId},
    );
  }

  Future<ChatSendAck> sendMessage({
    required String conversationId,
    required String clientMessageId,
    required String body,
    String? replyToMessageId,
  }) async {
    if (connectionStatus != ChatConnectionStatus.connected) {
      throw const AppFailure.network(detail: 'DISCONNECTED');
    }

    final trimmedReplyId = replyToMessageId?.trim();
    final dynamic rawAck;
    try {
      rawAck = await socketClient
          .emitWithAck(
            'chat.send_message',
            <String, Object?>{
              'conversationId': conversationId,
              'clientMessageId': clientMessageId,
              'body': body,
              if (trimmedReplyId != null && trimmedReplyId.isNotEmpty)
                'replyToMessageId': trimmedReplyId,
            },
          )
          .timeout(ChatPolicy.socketAckTimeout);
    } on TimeoutException {
      throw const AppFailure.timeout();
    }

    final ack = _asMap(rawAck);
    if (ack == null) {
      throw const AppFailure.network(detail: 'INVALID_ACK');
    }

    if (ack['ok'] == true) {
      final data = _asMap(ack['data']) ?? ack;
      final messageId = data['messageId']?.toString();
      if (messageId == null || messageId.isEmpty) {
        throw const AppFailure.unexpected(detail: 'Missing ack messageId');
      }
      final ackClientId =
          data['clientMessageId']?.toString() ?? clientMessageId;
      final createdAt =
          DateTime.tryParse(data['createdAt']?.toString() ?? '')?.toUtc() ??
              DateTime.now().toUtc();
      final replyTo = ChatMapper.replyPreviewFromMap(_asMap(data['replyTo']));
      final resolvedReplyId =
          data['replyToMessageId']?.toString() ?? replyTo?.messageId;
      return ChatSendAck(
        messageId: messageId,
        clientMessageId: ackClientId,
        createdAt: createdAt,
        replyToMessageId:
            (resolvedReplyId == null || resolvedReplyId.isEmpty)
                ? null
                : resolvedReplyId,
        replyTo: replyTo,
      );
    }

    final rawCode = ack['errorCode']?.toString();
    if (rawCode == null || rawCode == 'DISCONNECTED') {
      throw const AppFailure.network(detail: 'DISCONNECTED');
    }

    final errorCode = ApiErrorCode.fromWireName(rawCode);
    throw AppFailure.api(
      code: errorCode,
      rawCode: rawCode,
      statusCode: _statusCodeForErrorCode(errorCode),
      serverMessage: ack['message']?.toString(),
    );
  }

  void sendTyping({
    required String conversationId,
    required bool isTyping,
  }) {
    if (connectionStatus != ChatConnectionStatus.connected) {
      return;
    }
    socketClient.emit(
      'chat.typing',
      <String, Object?>{
        'conversationId': conversationId,
        'isTyping': isTyping,
      },
    );
  }

  void markRead({
    required String conversationId,
    required String lastReadMessageId,
  }) {
    if (connectionStatus != ChatConnectionStatus.connected) {
      return;
    }
    socketClient.emit(
      'chat.mark_read',
      <String, Object?>{
        'conversationId': conversationId,
        'lastReadMessageId': lastReadMessageId,
      },
    );
  }

  void disconnect() {
    _detachListeners();
    socketClient.disconnect();
  }

  Future<void> dispose() async {
    _detachListeners();
    await _statusSubscription?.cancel();
    await _eventsController.close();
    await _statusController.close();
  }

  void _attachListenersIfNeeded() {
    if (_listenersAttached) {
      return;
    }
    _detachListeners();
    socketClient.on('system.connected', _onSystemConnected);
    socketClient.on('system.error', _onSystemError);
    socketClient.on('chat.message_created', _onMessageCreated);
    socketClient.on('chat.messages_read', _onMessagesRead);
    socketClient.on('chat.typing', _onTyping);
    socketClient.on('journey.status_changed', _onJourneyStatusChanged);
    socketClient.on('matching.match_created', _onMatchCreated);
    _listenersAttached = true;
  }

  void _detachListeners() {
    socketClient.off('system.connected', _onSystemConnected);
    socketClient.off('system.error', _onSystemError);
    socketClient.off('chat.message_created', _onMessageCreated);
    socketClient.off('chat.messages_read', _onMessagesRead);
    socketClient.off('chat.typing', _onTyping);
    socketClient.off('journey.status_changed', _onJourneyStatusChanged);
    socketClient.off('matching.match_created', _onMatchCreated);
    _listenersAttached = false;
  }

  void _emitEvent(ChatRealtimeEvent? event) {
    if (event != null && !_eventsController.isClosed) {
      _eventsController.add(event);
    }
  }

  void _onSystemConnected(dynamic data) {
    _emitEvent(ChatMapper.tryParseConnected(data));
  }

  void _onSystemError(dynamic data) {
    _emitEvent(ChatMapper.tryParseSystemError(data));
  }

  void _onMessageCreated(dynamic data) {
    _emitEvent(ChatMapper.tryParseMessageCreated(data));
  }

  void _onMessagesRead(dynamic data) {
    _emitEvent(ChatMapper.tryParseMessagesRead(data));
  }

  void _onTyping(dynamic data) {
    _emitEvent(ChatMapper.tryParseTyping(data));
  }

  void _onJourneyStatusChanged(dynamic data) {
    _emitEvent(ChatMapper.tryParseJourneyStatusChanged(data));
  }

  void _onMatchCreated(dynamic data) {
    _emitEvent(ChatMapper.tryParseMatchCreated(data));
  }

  static ChatConnectionStatus _mapStatus(SocketConnectionStatus status) {
    return switch (status) {
      SocketConnectionStatus.disconnected => ChatConnectionStatus.disconnected,
      SocketConnectionStatus.connecting => ChatConnectionStatus.connecting,
      SocketConnectionStatus.connected => ChatConnectionStatus.connected,
    };
  }

  static int _statusCodeForErrorCode(ApiErrorCode code) {
    return switch (code) {
      ApiErrorCode.validationError => 400,
      ApiErrorCode.unauthorized ||
      ApiErrorCode.tokenExpired ||
      ApiErrorCode.refreshTokenReused =>
        401,
      ApiErrorCode.forbidden ||
      ApiErrorCode.userBlocked ||
      ApiErrorCode.accountSuspended =>
        403,
      ApiErrorCode.notFound => 404,
      ApiErrorCode.conflict => 409,
      ApiErrorCode.rateLimitExceeded => 429,
      _ => 500,
    };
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
}
