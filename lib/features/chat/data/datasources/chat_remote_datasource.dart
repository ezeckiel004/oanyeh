import 'dart:convert';

import 'package:oanyeh_api/oanyeh_api.dart';

import '../../../../core/api/dio_client.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/storage/secure_token_storage.dart';

/// Remote REST datasource calling `/api/v1/conversations*` via [ChatApi].
class ChatRemoteDataSource {
  ChatRemoteDataSource({
    required this.dioClient,
    required OanyehApi api,
    required this.tokenStorage,
  })  : _chatApi = api.getChatApi(),
        _authApi = api.getAuthApi();

  final DioClient dioClient;
  final ChatApi _chatApi;
  final AuthApi _authApi;
  final TokenStorage tokenStorage;

  String? _cachedUserId;

  Future<ConversationListResponse> listConversations({
    int page = 1,
    int limit = 20,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _chatApi.chatListConversations(
        page: page,
        limit: limit,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty conversations response',
        );
      }
      return data;
    });
  }

  Future<MessageCursorResponse> listMessages({
    required String conversationId,
    String? cursor,
    int limit = 30,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _chatApi.chatListMessages(
        conversationId: conversationId,
        cursor: cursor,
        limit: limit,
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty conversation messages response',
        );
      }
      return data;
    });
  }

  Future<MessageView> sendMessage({
    required String conversationId,
    required String body,
  }) {
    return dioClient.runGuarded((_) async {
      final response = await _chatApi.chatSendMessage(
        conversationId: conversationId,
        sendMessageRequest: SendMessageRequest(body: body),
      );
      final data = response.data;
      if (data == null) {
        throw const AppFailure.unexpected(
          detail: 'Empty send message response',
        );
      }
      return data;
    });
  }

  Future<void> markRead({
    required String conversationId,
    required String lastReadMessageId,
  }) {
    return dioClient.runGuarded((_) async {
      await _chatApi.chatMarkRead(
        conversationId: conversationId,
        markReadRequest: MarkReadRequest(lastReadMessageId: lastReadMessageId),
      );
    });
  }

  /// Resolves current user ID via `/api/v1/auth/me` or safe JWT `sub` claim
  /// fallback without logging any credentials (R7).
  Future<String?> getCurrentUserId() async {
    if (_cachedUserId != null && _cachedUserId!.isNotEmpty) {
      return _cachedUserId;
    }

    try {
      final me = await dioClient.runGuarded((_) async {
        final response = await _authApi.authGetMe();
        return response.data;
      });
      if (me != null && me.id.isNotEmpty) {
        _cachedUserId = me.id;
        return _cachedUserId;
      }
    } on AppFailure {
      // Fallback to local JWT subject claim when `/auth/me` is unreachable.
    }

    final token = await tokenStorage.readAccessToken();
    final sub = _extractJwtSubject(token);
    if (sub != null && sub.isNotEmpty) {
      _cachedUserId = sub;
    }
    return _cachedUserId;
  }

  static String? _extractJwtSubject(String? token) {
    if (token == null || token.isEmpty) {
      return null;
    }
    final parts = token.split('.');
    if (parts.length < 2) {
      return null;
    }
    try {
      final normalized = base64Url.normalize(parts[1]);
      final decoded = utf8.decode(base64Url.decode(normalized));
      final payload = jsonDecode(decoded);
      if (payload is Map<String, dynamic>) {
        final sub = payload['sub'] ?? payload['userId'];
        return sub?.toString();
      }
    } on FormatException {
      return null;
    }
    return null;
  }
}
