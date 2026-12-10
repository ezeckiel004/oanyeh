import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/core_providers.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/realtime/socket_client.dart';
import 'package:oanyeh/features/chat/data/chat_data_providers.dart';
import 'package:oanyeh/features/chat/data/datasources/chat_realtime_datasource.dart';
import 'package:oanyeh/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:oanyeh/features/chat/data/mappers/chat_mapper.dart';
import 'package:oanyeh/features/chat/data/repositories/chat_realtime_repository_impl.dart';
import 'package:oanyeh/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_enums.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_message.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_realtime_events.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

class FakeSocketClient extends SocketClient {
  FakeSocketClient({required super.tokenStorage});

  final StreamController<SocketConnectionStatus> _fakeStatusController =
      StreamController<SocketConnectionStatus>.broadcast();
  final Map<String, List<void Function(dynamic)>> _handlers =
      <String, List<void Function(dynamic)>>{};
  final List<Map<String, Object?>> emittedEvents = <Map<String, Object?>>[];

  SocketConnectionStatus _fakeStatus = SocketConnectionStatus.disconnected;
  int connectCalls = 0;
  int disconnectCalls = 0;
  Future<dynamic> Function(String event, dynamic data)? onEmitWithAck;

  @override
  SocketConnectionStatus get status => _fakeStatus;

  @override
  Stream<SocketConnectionStatus> get statusStream =>
      _fakeStatusController.stream;

  void setFakeStatus(SocketConnectionStatus next) {
    _fakeStatus = next;
    if (!_fakeStatusController.isClosed) {
      _fakeStatusController.add(next);
    }
  }

  void dispatchServerEvent(String event, dynamic data) {
    final listeners = List<void Function(dynamic)>.from(
      _handlers[event] ?? const <void Function(dynamic)>[],
    );
    for (final listener in listeners) {
      listener(data);
    }
  }

  @override
  Future<void> connect() async {
    connectCalls++;
    setFakeStatus(SocketConnectionStatus.connected);
  }

  @override
  void on(String event, void Function(dynamic data) handler) {
    _handlers.putIfAbsent(event, () => <void Function(dynamic)>[]).add(handler);
  }

  @override
  void off(String event, [void Function(dynamic data)? handler]) {
    if (handler == null) {
      _handlers.remove(event);
    } else {
      _handlers[event]?.remove(handler);
    }
  }

  @override
  void emit(String event, [dynamic data]) {
    emittedEvents.add(<String, Object?>{'event': event, 'data': data});
  }

  @override
  Future<dynamic> emitWithAck(String event, dynamic data) async {
    emittedEvents.add(<String, Object?>{'event': event, 'data': data});
    if (onEmitWithAck != null) {
      return onEmitWithAck!(event, data);
    }
    return const <String, Object?>{'ok': true};
  }

  @override
  void disconnect() {
    disconnectCalls++;
    setFakeStatus(SocketConnectionStatus.disconnected);
  }

  @override
  Future<void> dispose() async {
    await _fakeStatusController.close();
  }
}

String _makeJwtWithSub(String userId) {
  final header = base64Url.encode(utf8.encode('{"alg":"HS256","typ":"JWT"}'));
  final payload = base64Url.encode(utf8.encode('{"sub":"$userId"}'));
  return '$header.$payload.sig';
}

void main() {
  group('ChatMapper, ChatRepositoryImpl & ChatRealtimeRepositoryImpl', () {
    late InMemoryTokenStorage tokenStorage;

    ChatRepositoryImpl createRepo(MockHttpHandler handler) {
      final adapter = MockDioHttpClientAdapter(handler);
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = adapter;
      final dioClient = DioClient(tokenStorage: tokenStorage, dio: dio);
      final api = OanyehApi(dio: dioClient.dio);
      final dataSource = ChatRemoteDataSource(
        dioClient: dioClient,
        api: api,
        tokenStorage: tokenStorage,
      );
      return ChatRepositoryImpl(remoteDataSource: dataSource);
    }

    setUp(() async {
      tokenStorage = InMemoryTokenStorage();
      await tokenStorage.saveTokens(
        accessToken: _makeJwtWithSub('user-jwt-1'),
        refreshToken: 'jwt-refresh',
      );
    });

    test('listConversations, listMessages, sendMessageRest, markReadRest and getCurrentUserId', () async {
      var emptyConversations = false;
      var emptyMessages = false;
      var emptySend = false;
      var authMeOk = true;

      final repo = createRepo((RequestOptions options, int _) async {
        if (options.path == '/api/v1/conversations') {
          if (emptyConversations) {
            return MockDioHttpClientAdapter.jsonResponse(null);
          }
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'items': <Map<String, dynamic>>[
              <String, dynamic>{
                'conversationId': 'conv-1',
                'matchId': 'match-1',
                'isReadOnly': false,
                'unreadCount': 2,
                'lastMessageAt': '2026-11-28T11:00:00.000Z',
                'lastMessage': <String, dynamic>{
                  'messageId': 'msg-1',
                  'conversationId': 'conv-1',
                  'senderId': 'partner-1',
                  'body': 'Bonjour !',
                  'readAt': null,
                  'createdAt': '2026-11-28T11:00:00.000Z',
                },
                'partner': <String, dynamic>{
                  'userId': 'partner-1',
                  'displayName': 'Sarah',
                  'age': 28,
                  'city': 'Paris',
                  'countryCode': 'FR',
                  'distanceKm': 3,
                  'bio': 'Attentive.',
                  'avatarUrl': null,
                  'relationshipMode': 'DATING',
                  'faithPreference': 'WITH_FAITH',
                  'intentions': <String>['Relation sérieuse'],
                  'values': <String>['Dialogue'],
                },
              },
            ],
            'pagination': <String, dynamic>{
              'page': 1,
              'limit': 20,
              'total': 1,
              'totalPages': 1,
            },
          });
        }

        if (options.path == '/api/v1/conversations/conv-1/messages') {
          if (options.method == 'GET') {
            if (emptyMessages) {
              return MockDioHttpClientAdapter.jsonResponse(null);
            }
            return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
              'items': <Map<String, dynamic>>[
                // API returns newest -> oldest
                <String, dynamic>{
                  'messageId': 'msg-2',
                  'conversationId': 'conv-1',
                  'senderId': 'user-me',
                  'body': 'Deuxième',
                  'readAt': null,
                  'createdAt': '2026-11-28T11:05:00.000Z',
                },
                <String, dynamic>{
                  'messageId': 'msg-1',
                  'conversationId': 'conv-1',
                  'senderId': 'partner-1',
                  'body': 'Premier',
                  'readAt': '2026-11-28T11:02:00.000Z',
                  'createdAt': '2026-11-28T11:00:00.000Z',
                },
              ],
              'nextCursor': 'cursor-1',
              'hasMore': true,
            });
          }

          expect(options.method, 'POST');
          if (emptySend) {
            return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 201);
          }
          final decoded = options.data is Map<String, dynamic>
              ? options.data as Map<String, dynamic>
              : jsonDecode(options.data as String) as Map<String, dynamic>;
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'messageId': 'msg-3',
              'conversationId': 'conv-1',
              'senderId': 'user-me',
              'body': decoded['body'],
              'readAt': null,
              'createdAt': '2026-11-28T11:10:00.000Z',
            },
            statusCode: 201,
          );
        }

        if (options.path == '/api/v1/conversations/conv-1/read') {
          expect(options.method, 'POST');
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
        }

        if (options.path == '/api/v1/auth/me') {
          if (!authMeOk) {
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'statusCode': 500,
                'errorCode': 'INTERNAL_ERROR',
              },
              statusCode: 500,
            );
          }
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'id': 'user-me',
            'email': 'me@example.com',
            'role': 'USER',
            'status': 'ACTIVE',
            'emailVerified': true,
            'phoneVerified': false,
            'hasCompletedProfile': true,
            'createdAt': '2026-11-28T09:00:00.000Z',
          });
        }

        throw StateError('Unexpected path ${options.path}');
      });

      final convPage = await repo.listConversations();
      expect(convPage.items.length, 1);
      expect(convPage.items.single.partner.displayName, 'Sarah');
      expect(
        convPage.items.single.partner.relationshipMode,
        ChatPartnerRelationshipMode.dating,
      );
      expect(
        convPage.items.single.partner.faithPreference,
        ChatPartnerFaithPreference.withFaith,
      );

      final msgPage = await repo.listMessages(
        conversationId: 'conv-1',
        cursor: 'cur-0',
      );
      // Normalized chronologically oldest -> newest
      expect(msgPage.items.map((m) => m.messageId).toList(), <String>[
        'msg-1',
        'msg-2',
      ]);
      expect(msgPage.nextCursor, 'cursor-1');
      expect(msgPage.hasMore, isTrue);

      final sent = await repo.sendMessageRest(
        conversationId: 'conv-1',
        body: 'Merci Sarah',
        clientMessageId: 'cid-99',
      );
      expect(sent.messageId, 'msg-3');
      expect(sent.clientMessageId, 'cid-99');

      await repo.markReadRest(
        conversationId: 'conv-1',
        lastReadMessageId: 'msg-1',
      );

      expect(await repo.getCurrentUserId(), 'user-me');
      // Cached value returned on subsequent call
      expect(await repo.getCurrentUserId(), 'user-me');

      // Verify JWT `sub` fallback when `/auth/me` fails on fresh repo
      authMeOk = false;
      final fallbackRepo = createRepo((RequestOptions options, int _) async {
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{'statusCode': 500, 'errorCode': 'INTERNAL_ERROR'},
          statusCode: 500,
        );
      });
      expect(await fallbackRepo.getCurrentUserId(), 'user-jwt-1');

      // Token change invalidates cached userId automatically
      await tokenStorage.saveTokens(
        accessToken: _makeJwtWithSub('user-jwt-2'),
        refreshToken: 'jwt-refresh-2',
      );
      expect(await fallbackRepo.getCurrentUserId(), 'user-jwt-2');

      // Explicit clearUserCache + cleared storage returns null
      await tokenStorage.clear();
      fallbackRepo.clearUserCache();
      expect(await fallbackRepo.getCurrentUserId(), isNull);
      await tokenStorage.saveTokens(
        accessToken: _makeJwtWithSub('user-jwt-1'),
        refreshToken: 'jwt-refresh',
      );

      // Empty response error checks
      emptyConversations = true;
      await expectLater(
        () => repo.listConversations(),
        throwsA(isA<UnexpectedFailure>()),
      );
      emptyMessages = true;
      await expectLater(
        () => repo.listMessages(conversationId: 'conv-1'),
        throwsA(isA<UnexpectedFailure>()),
      );
      emptySend = true;
      await expectLater(
        () => repo.sendMessageRest(conversationId: 'conv-1', body: 'Test'),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('ChatMapper maps enum unknowns and realtime payloads safely', () {
      expect(
        ChatMapper.mapRelationshipMode(RelationshipMode.unknownDefaultOpenApi),
        ChatPartnerRelationshipMode.unknown,
      );
      expect(
        ChatMapper.mapFaithPreference(FaithPreference.unknownDefaultOpenApi),
        ChatPartnerFaithPreference.unknown,
      );
      expect(ChatMapper.tryParseConnected(null), isNull);
      expect(ChatMapper.tryParseMessageCreated(<String, dynamic>{}), isNull);
      expect(ChatMapper.tryParseMessagesRead(<String, dynamic>{}), isNull);
      expect(ChatMapper.tryParseTyping(<String, dynamic>{}), isNull);
      expect(
        ChatMapper.tryParseJourneyStatusChanged(<String, dynamic>{}),
        isNull,
      );
      expect(ChatMapper.tryParseMatchCreated(<String, dynamic>{}), isNull);

      final matchCreated = ChatMapper.tryParseMatchCreated(<Object?, Object?>{
        'matchId': 'm-1',
        'journeyId': 'j-1',
        'conversationId': 'c-1',
        'partner': <Object?, Object?>{
          'userId': 'u-2',
          'displayName': 'David',
        },
        'matchedAt': '2026-11-28T10:30:00.000Z',
      });
      expect(matchCreated, isA<ChatMatchCreatedRealtimeEvent>());
      expect(matchCreated?.partnerDisplayName, 'David');
    });

    test('ChatRealtimeDataSource & ChatRealtimeRepositoryImpl handle connect, events, acks and errors', () async {
      final fakeSocket = FakeSocketClient(tokenStorage: tokenStorage);
      final ds = ChatRealtimeDataSource(socketClient: fakeSocket);
      final repo = ChatRealtimeRepositoryImpl(realtimeDataSource: ds);
      addTearDown(ds.dispose);

      // While disconnected
      expect(repo.connectionStatus, ChatConnectionStatus.disconnected);
      final disconnectedJoin = await repo.joinConversation('conv-1');
      expect(disconnectedJoin.joined, isFalse);
      expect(disconnectedJoin.errorCode, 'DISCONNECTED');
      await expectLater(
        () => repo.sendMessage(
          conversationId: 'conv-1',
          clientMessageId: 'cid-1',
          body: 'Salut',
        ),
        throwsA(isA<NetworkFailure>()),
      );

      final statuses = <ChatConnectionStatus>[];
      final events = <ChatRealtimeEvent>[];
      final statusSub = repo.connectionStatusStream.listen(statuses.add);
      final eventSub = repo.eventsStream.listen(events.add);
      addTearDown(statusSub.cancel);
      addTearDown(eventSub.cancel);

      await repo.connect();
      expect(repo.connectionStatus, ChatConnectionStatus.connected);

      fakeSocket.onEmitWithAck = (String event, dynamic _) async {
        if (event == 'chat.join_conversation') {
          return const <String, Object?>{'ok': true};
        }
        return <String, Object?>{
          'ok': true,
          'data': <String, Object?>{
            'messageId': 'srv-msg-1',
            'clientMessageId': 'cid-1',
            'createdAt': '2026-11-28T12:00:00.000Z',
          },
        };
      };

      final joinResult = await repo.joinConversation('conv-1');
      expect(joinResult.joined, isTrue);

      final ack = await repo.sendMessage(
        conversationId: 'conv-1',
        clientMessageId: 'cid-1',
        body: 'Bonjour',
      );
      expect(ack.messageId, 'srv-msg-1');
      expect(ack.clientMessageId, 'cid-1');

      repo.sendTyping(conversationId: 'conv-1', isTyping: true);
      repo.markRead(conversationId: 'conv-1', lastReadMessageId: 'srv-msg-1');
      await repo.leaveConversation('conv-1');

      expect(
        fakeSocket.emittedEvents.map((e) => e['event']).toList(),
        containsAll(<String>[
          'chat.join_conversation',
          'chat.send_message',
          'chat.typing',
          'chat.mark_read',
          'chat.leave_conversation',
        ]),
      );

      // Dispatch server events
      fakeSocket.dispatchServerEvent('system.connected', <String, dynamic>{
        'userId': 'user-me',
        'serverTime': '2026-11-28T12:00:00.000Z',
      });
      fakeSocket.dispatchServerEvent('system.error', <String, dynamic>{
        'errorCode': 'RATE_LIMIT_EXCEEDED',
        'message': 'Trop rapide',
      });
      fakeSocket.dispatchServerEvent('chat.message_created', <String, dynamic>{
        'messageId': 'srv-msg-2',
        'conversationId': 'conv-1',
        'clientMessageId': 'cid-2',
        'senderId': 'partner-1',
        'body': 'Coucou',
        'createdAt': '2026-11-28T12:01:00.000Z',
      });
      fakeSocket.dispatchServerEvent('chat.messages_read', <String, dynamic>{
        'conversationId': 'conv-1',
        'readerId': 'partner-1',
        'lastReadMessageId': 'srv-msg-1',
        'readAt': '2026-11-28T12:02:00.000Z',
      });
      fakeSocket.dispatchServerEvent('chat.typing', <String, dynamic>{
        'conversationId': 'conv-1',
        'userId': 'partner-1',
        'isTyping': true,
      });
      fakeSocket.dispatchServerEvent('journey.status_changed', <String, dynamic>{
        'journeyId': 'j-1',
        'status': 'BLOCKED',
        'changedAt': '2026-11-28T12:03:00.000Z',
      });
      fakeSocket.dispatchServerEvent('matching.match_created', <String, dynamic>{
        'matchId': 'm-1',
        'journeyId': 'j-1',
        'conversationId': 'conv-2',
        'partner': <String, dynamic>{
          'userId': 'partner-2',
          'displayName': 'David',
        },
      });

      await Future<void>.delayed(Duration.zero);
      expect(events.length, 7);
      expect(events[0], isA<ChatConnectedRealtimeEvent>());
      expect(events[1], isA<ChatSystemErrorRealtimeEvent>());
      expect(events[2], isA<ChatMessageCreatedRealtimeEvent>());
      expect(events[3], isA<ChatMessagesReadRealtimeEvent>());
      expect(events[4], isA<ChatTypingRealtimeEvent>());
      expect(events[5], isA<ChatJourneyStatusChangedRealtimeEvent>());
      expect(events[6], isA<ChatMatchCreatedRealtimeEvent>());

      // Server error ack maps to ApiFailure
      fakeSocket.onEmitWithAck = (_, _) async => const <String, Object?>{
            'ok': false,
            'errorCode': 'USER_BLOCKED',
          };
      await expectLater(
        () => repo.sendMessage(
          conversationId: 'conv-1',
          clientMessageId: 'cid-3',
          body: 'Test',
        ),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.userBlocked,
          ),
        ),
      );

      repo.disconnect();
      expect(repo.connectionStatus, ChatConnectionStatus.disconnected);
    });

    test('chatDataProviders build datasources and repositories cleanly', () {
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = MockDioHttpClientAdapter(
          (_, _) async => MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{'items': <Object>[]},
          ),
        );
      final dioClient = DioClient(tokenStorage: tokenStorage, dio: dio);
      final fakeSocket = FakeSocketClient(tokenStorage: tokenStorage);
      final container = ProviderContainer(
        overrides: <Override>[
          tokenStorageProvider.overrideWithValue(tokenStorage),
          dioClientProvider.overrideWithValue(dioClient),
          oanyehApiProvider.overrideWithValue(OanyehApi(dio: dioClient.dio)),
          socketClientProvider.overrideWithValue(fakeSocket),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(chatRemoteDataSourceProvider),
        isA<ChatRemoteDataSource>(),
      );
      expect(
        container.read(chatRealtimeDataSourceProvider),
        isA<ChatRealtimeDataSource>(),
      );
      expect(container.read(chatRepositoryProvider), isA<ChatRepositoryImpl>());
      expect(
        container.read(chatRealtimeRepositoryProvider),
        isA<ChatRealtimeRepositoryImpl>(),
      );
    });

    test(
      'AI companion mapper & repository endpoints (prompt + toggle)',
      () async {
        final parsedAiEvent = ChatMapper.tryParseMessageCreated(<String, dynamic>{
          'messageId': 'ai-rt-1',
          'conversationId': 'conv-1',
          'senderId': null,
          'senderType': 'AI_COMPANION',
          'body': 'Bienvenue dans votre discussion !',
          'createdAt': '2026-12-10T10:00:00.000Z',
        });
        expect(parsedAiEvent, isNotNull);
        expect(parsedAiEvent!.message.isAiCompanion, isTrue);
        expect(
          parsedAiEvent.message.senderId,
          ChatMessage.aiCompanionSentinelId,
        );

        final repo = createRepo((RequestOptions options, int _) async {
          if (options.path == '/api/v1/conversations/conv-1/ai-prompt') {
            expect(options.method, 'POST');
            final payload = options.data as Map<String, dynamic>;
            expect(payload['promptKind'], 'ICEBREAKER');
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'messageId': 'ai-msg-1',
                'conversationId': 'conv-1',
                'senderId': ChatMessage.aiCompanionSentinelId,
                'senderType': 'AI_COMPANION',
                'body': 'Quel petit bonheur vous a fait sourire cette semaine ?',
                'readAt': null,
                'createdAt': '2026-12-10T10:05:00.000Z',
              },
              statusCode: 201,
            );
          }
          if (options.path == '/api/v1/conversations/conv-1/ai-companion') {
            expect(options.method, 'PATCH');
            final payload = options.data as Map<String, dynamic>;
            expect(payload['enabled'], isFalse);
            return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
              'conversationId': 'conv-1',
              'aiCompanionEnabled': false,
            });
          }
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 404);
        });

        final aiMsg = await repo.triggerAiPrompt(
          conversationId: 'conv-1',
          promptType: AiChatPromptType.icebreaker,
        );
        expect(aiMsg.isAiCompanion, isTrue);
        expect(aiMsg.senderType, MessageSenderType.aiCompanion);

        final enabledAfterToggle = await repo.toggleAiCompanion(
          conversationId: 'conv-1',
          enabled: false,
        );
        expect(enabledAfterToggle, isFalse);
      },
    );

    test(
      'quote-reply parsing and transport over REST & Socket.IO',
      () async {
        final parsedQuotedEvent =
            ChatMapper.tryParseMessageCreated(<String, dynamic>{
          'messageId': 'msg-reply-rt',
          'conversationId': 'conv-1',
          'senderId': 'partner-1',
          'senderType': 'USER',
          'replyToMessageId': 'msg-orig-1',
          'replyTo': <String, dynamic>{
            'messageId': 'msg-orig-1',
            'senderId': 'user-me',
            'senderType': 'USER',
            'body': 'Message original',
            'createdAt': '2026-12-10T10:00:00.000Z',
          },
          'body': 'Bien reçu !',
          'createdAt': '2026-12-10T10:02:00.000Z',
        });
        expect(parsedQuotedEvent, isNotNull);
        expect(parsedQuotedEvent!.message.replyToMessageId, 'msg-orig-1');
        expect(parsedQuotedEvent.message.replyTo?.body, 'Message original');

        final repo = createRepo((RequestOptions options, int _) async {
          if (options.path == '/api/v1/conversations/conv-1/messages' &&
              options.method == 'POST') {
            final payload = options.data as Map<String, dynamic>;
            expect(payload['replyToMessageId'], 'msg-orig-1');
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'messageId': 'msg-reply-rest',
                'conversationId': 'conv-1',
                'senderId': 'user-me',
                'senderType': 'USER',
                'replyToMessageId': 'msg-orig-1',
                'replyTo': <String, dynamic>{
                  'messageId': 'msg-orig-1',
                  'senderId': 'partner-1',
                  'senderType': 'USER',
                  'body': 'Question du partenaire',
                  'createdAt': '2026-12-10T10:00:00.000Z',
                },
                'body': payload['body'],
                'readAt': null,
                'createdAt': '2026-12-10T10:03:00.000Z',
              },
              statusCode: 201,
            );
          }
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 404);
        });

        final sentRest = await repo.sendMessageRest(
          conversationId: 'conv-1',
          body: 'Voici ma réponse',
          replyToMessageId: 'msg-orig-1',
        );
        expect(sentRest.replyToMessageId, 'msg-orig-1');
        expect(sentRest.replyTo?.body, 'Question du partenaire');

        final fakeSocket = FakeSocketClient(tokenStorage: tokenStorage);
        final rtDataSource = ChatRealtimeDataSource(socketClient: fakeSocket);
        await rtDataSource.connect();
        fakeSocket.onEmitWithAck = (String event, dynamic data) async {
          expect(event, 'chat.send_message');
          final map = data as Map<Object?, Object?>;
          expect(map['replyToMessageId'], 'msg-orig-1');
          return <String, Object?>{
            'ok': true,
            'data': <String, Object?>{
              'messageId': 'msg-reply-ws',
              'clientMessageId': 'cid-quote',
              'replyToMessageId': 'msg-orig-1',
              'replyTo': <String, Object?>{
                'messageId': 'msg-orig-1',
                'senderId': 'partner-1',
                'senderType': 'USER',
                'body': 'Question du partenaire',
                'createdAt': '2026-12-10T10:00:00.000Z',
              },
              'createdAt': '2026-12-10T10:04:00.000Z',
            },
          };
        };
        final ack = await rtDataSource.sendMessage(
          conversationId: 'conv-1',
          clientMessageId: 'cid-quote',
          body: 'Réponse WS',
          replyToMessageId: 'msg-orig-1',
        );
        expect(ack.replyToMessageId, 'msg-orig-1');
        expect(ack.replyTo?.body, 'Question du partenaire');
      },
    );
  });
}
