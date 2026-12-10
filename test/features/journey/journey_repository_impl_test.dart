import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/core_providers.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/realtime/socket_client.dart';
import 'package:oanyeh/features/journey/data/datasources/journey_realtime_datasource.dart';
import 'package:oanyeh/features/journey/data/datasources/journey_remote_datasource.dart';
import 'package:oanyeh/features/journey/data/journey_data_providers.dart';
import 'package:oanyeh/features/journey/data/mappers/journey_mapper.dart';
import 'package:oanyeh/features/journey/data/repositories/journey_repository_impl.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_entities.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_enums.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_realtime_event.dart';
import 'package:oanyeh_api/oanyeh_api.dart' as api;

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

class FakeSocketClient extends SocketClient {
  FakeSocketClient({required super.tokenStorage});

  final StreamController<SocketConnectionStatus> _fakeStatusController =
      StreamController<SocketConnectionStatus>.broadcast();
  final Map<String, List<void Function(dynamic data)>> handlers =
      <String, List<void Function(dynamic data)>>{};
  final List<(String, dynamic)> emittedWithAck = <(String, dynamic)>[];

  SocketConnectionStatus _fakeStatus = SocketConnectionStatus.disconnected;
  int connectCalls = 0;
  bool stayDisconnectedOnConnect = false;

  @override
  SocketConnectionStatus get status => _fakeStatus;

  @override
  Stream<SocketConnectionStatus> get statusStream =>
      _fakeStatusController.stream;

  void setConnected() {
    _fakeStatus = SocketConnectionStatus.connected;
    _fakeStatusController.add(_fakeStatus);
  }

  void setDisconnected() {
    _fakeStatus = SocketConnectionStatus.disconnected;
    _fakeStatusController.add(_fakeStatus);
  }

  @override
  Future<void> connect() async {
    connectCalls++;
    if (!stayDisconnectedOnConnect) {
      setConnected();
    }
  }

  @override
  void on(String event, void Function(dynamic data) handler) {
    handlers.putIfAbsent(event, () => <void Function(dynamic data)>[]).add(
          handler,
        );
  }

  @override
  void off(String event, [void Function(dynamic data)? handler]) {
    if (handler == null) {
      handlers.remove(event);
    } else {
      handlers[event]?.remove(handler);
    }
  }

  @override
  Future<dynamic> emitWithAck(String event, dynamic data) async {
    emittedWithAck.add((event, data));
    return const <String, Object?>{'ok': true};
  }

  void dispatchServerEvent(String event, dynamic payload) {
    final list = List<void Function(dynamic data)>.from(
      handlers[event] ?? const <void Function(dynamic data)>[],
    );
    for (final handler in list) {
      handler(payload);
    }
  }

  @override
  Future<void> dispose() async {
    await _fakeStatusController.close();
  }
}

Map<String, dynamic> _partnerPayload() => <String, dynamic>{
      'userId': '22222222-2222-4222-8222-222222222222',
      'displayName': 'David',
      'age': 31,
      'city': 'Lyon',
      'countryCode': 'FR',
      'distanceKm': 5,
      'bio': 'Sincère et attentif.',
      'avatarUrl': null,
      'relationshipMode': 'DATING',
      'faithPreference': 'WITH_FAITH',
      'intentions': <String>['Relation sérieuse'],
      'values': <String>['Respect'],
    };

Map<String, dynamic> _journeyDetailPayload() => <String, dynamic>{
      'journeyId': '11111111-1111-4111-8111-111111111111',
      'matchId': '33333333-3333-4333-8333-333333333333',
      'mode': 'DATING',
      'faithMode': 'WITH_FAITH',
      'status': 'ACTIVE',
      'currentTierNumber': 3,
      'totalTiers': 5,
      'partner': _partnerPayload(),
      'tiers': <Map<String, dynamic>>[
        <String, dynamic>{
          'tierNumber': 1,
          'status': 'COMPLETED',
          'questionsCount': 5,
          'myAnsweredCount': 5,
          'partnerAnsweredCount': 5,
          'isRevealed': true,
          'unlockedAt': '2026-11-26T10:00:00.000Z',
          'completedAt': '2026-11-26T12:00:00.000Z',
        },
        <String, dynamic>{
          'tierNumber': 2,
          'status': 'COMPLETED',
          'questionsCount': 5,
          'myAnsweredCount': 5,
          'partnerAnsweredCount': 5,
          'isRevealed': true,
        },
        <String, dynamic>{
          'tierNumber': 3,
          'status': 'IN_PROGRESS',
          'questionsCount': 5,
          'myAnsweredCount': 1,
          'partnerAnsweredCount': 2,
          'isRevealed': false,
        },
        <String, dynamic>{
          'tierNumber': 4,
          'status': 'LOCKED',
          'questionsCount': 5,
          'myAnsweredCount': 0,
          'partnerAnsweredCount': 0,
          'isRevealed': false,
        },
        <String, dynamic>{
          'tierNumber': 5,
          'status': 'LOCKED',
          'questionsCount': 5,
          'myAnsweredCount': 0,
          'partnerAnsweredCount': 0,
          'isRevealed': false,
        },
      ],
      'startedAt': '2026-11-26T10:00:00.000Z',
      'completedAt': null,
    };

void main() {
  group('JourneyMapper, JourneyRemoteDataSource, JourneyRealtimeDataSource & JourneyRepositoryImpl', () {
    late InMemoryTokenStorage tokenStorage;
    late FakeSocketClient fakeSocket;

    JourneyRepositoryImpl createRepo(MockHttpHandler handler) {
      final adapter = MockDioHttpClientAdapter(handler);
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = adapter;
      final dioClient = DioClient(
        tokenStorage: tokenStorage,
        dio: dio,
      );
      final apiClient = api.OanyehApi(dio: dioClient.dio);
      final remote = JourneyRemoteDataSource(
        dioClient: dioClient,
        api: apiClient,
      );
      final realtime = JourneyRealtimeDataSource(socketClient: fakeSocket);
      return JourneyRepositoryImpl(
        remoteDataSource: remote,
        realtimeDataSource: realtime,
      );
    }

    setUp(() async {
      tokenStorage = InMemoryTokenStorage();
      await tokenStorage.saveTokens(
        accessToken: 'jwt-access',
        refreshToken: 'jwt-refresh',
      );
      fakeSocket = FakeSocketClient(tokenStorage: tokenStorage);
    });

    tearDown(() async {
      await fakeSocket.dispose();
    });

    test('listJourneys, getJourneyByMatch, getJourneyDetail handle 200 and empty body errors', () async {
      var returnEmpty = false;
      final repo = createRepo((RequestOptions options, int _) async {
        if (returnEmpty) {
          return MockDioHttpClientAdapter.jsonResponse(null);
        }
        if (options.path == '/api/v1/journeys') {
          expect(options.queryParameters['page'], 1);
          expect(options.queryParameters['limit'], 20);
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'items': <Map<String, dynamic>>[
              <String, dynamic>{
                'journeyId': '11111111-1111-4111-8111-111111111111',
                'matchId': '33333333-3333-4333-8333-333333333333',
                'mode': 'FRIENDSHIP',
                'faithMode': 'WITHOUT_FAITH',
                'status': 'ACTIVE',
                'currentTierNumber': 1,
                'totalTiers': 5,
                'partner': _partnerPayload(),
                'startedAt': '2026-11-28T10:00:00.000Z',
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
        return MockDioHttpClientAdapter.jsonResponse(_journeyDetailPayload());
      });

      final list = await repo.listJourneys();
      expect(list.items.single.mode, JourneyMode.friendship);
      expect(list.items.single.faithMode, JourneyFaithMode.withoutFaith);

      final byMatch = await repo.getJourneyByMatch(
        '33333333-3333-4333-8333-333333333333',
      );
      expect(byMatch.currentTierNumber, 3);
      expect(byMatch.tiers.length, 5);

      final detail = await repo.getJourneyDetail(
        '11111111-1111-4111-8111-111111111111',
      );
      expect(detail.partner.displayName, 'David');
      expect(detail.tiers[3].status, TierStatus.locked);

      returnEmpty = true;
      await expectLater(
        () => repo.listJourneys(),
        throwsA(isA<UnexpectedFailure>()),
      );
      await expectLater(
        () => repo.getJourneyByMatch('33333333-3333-4333-8333-333333333333'),
        throwsA(isA<UnexpectedFailure>()),
      );
      await expectLater(
        () => repo.getJourneyDetail('11111111-1111-4111-8111-111111111111'),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('getTierDetail maps questions/options and propagates 403 TIER_LOCKED (R2)', () async {
      var mode = 200;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.method, 'GET');
        if (mode == 403) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 403,
              'errorCode': 'TIER_LOCKED',
              'message': 'Palier verrouillé',
            },
            statusCode: 403,
          );
        }
        if (mode == 204) {
          return MockDioHttpClientAdapter.jsonResponse(null);
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'journeyId': '11111111-1111-4111-8111-111111111111',
          'tierNumber': 3,
          'totalTiers': 5,
          'status': 'IN_PROGRESS',
          'isRevealed': false,
          'myAnsweredCount': 0,
          'partnerAnsweredCount': 2,
          'totalQuestions': 5,
          'summaryAvailable': false,
          'questions': <Map<String, dynamic>>[
            <String, dynamic>{
              'journeyQuestionId': 'q-2',
              'orderIndex': 2,
              'category': 'COMMUNICATION',
              'questionType': 'CHOICE_WITH_NOTE',
              'promptText': 'Comment dialoguer ?',
              'helperText': 'Note facultative',
              'options': <Map<String, dynamic>>[
                <String, dynamic>{
                  'optionKey': 'listen',
                  'label': 'Écoute',
                  'orderIndex': 2,
                },
                <String, dynamic>{
                  'optionKey': 'clarity',
                  'label': 'Clarté',
                  'orderIndex': 1,
                },
              ],
              'myAnswer': null,
              'partnerHasAnswered': true,
            },
            <String, dynamic>{
              'journeyQuestionId': 'q-1',
              'orderIndex': 1,
              'category': 'VALUES',
              'questionType': 'SINGLE_CHOICE',
              'promptText': 'Qu\'est-ce qui compte le plus ?',
              'options': <Map<String, dynamic>>[
                <String, dynamic>{
                  'optionKey': 'respect',
                  'label': 'Respect',
                  'orderIndex': 1,
                },
              ],
              'myAnswer': <String, dynamic>{
                'answerId': 'ans-1',
                'selectedOptionKey': 'respect',
                'selectedOptionLabel': 'Respect',
                'textResponse': null,
                'submittedAt': '2026-11-28T10:00:00.000Z',
              },
              'partnerHasAnswered': true,
            },
          ],
        });
      });

      final tier = await repo.getTierDetail(
        journeyId: '11111111-1111-4111-8111-111111111111',
        tierNumber: 3,
      );
      expect(tier.tierNumber, 3);
      expect(tier.partnerAnsweredCount, 2);
      // Sorted by orderIndex ascending
      expect(tier.questions.first.journeyQuestionId, 'q-1');
      expect(tier.questions.first.myAnswer?.selectedOptionKey, 'respect');
      expect(tier.questions.last.options.first.optionKey, 'clarity');

      mode = 403;
      await expectLater(
        () => repo.getTierDetail(
          journeyId: '11111111-1111-4111-8111-111111111111',
          tierNumber: 4,
        ),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.tierLocked,
          ),
        ),
      );

      mode = 204;
      await expectLater(
        () => repo.getTierDetail(
          journeyId: '11111111-1111-4111-8111-111111111111',
          tierNumber: 3,
        ),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('submitAnswer posts payload and handles justRevealed, 409 ALREADY_ANSWERED, and empty body', () async {
      var mode = 201;
      Map<String, dynamic>? sentBody;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(
          options.path,
          '/api/v1/journeys/j-1/tiers/3/questions/q-1/answer',
        );
        expect(options.method, 'POST');
        sentBody = options.data is Map<String, dynamic>
            ? options.data as Map<String, dynamic>
            : jsonDecode(options.data as String) as Map<String, dynamic>;

        if (mode == 409) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 409,
              'errorCode': 'ALREADY_ANSWERED',
              'message': 'Déjà répondu',
            },
            statusCode: 409,
          );
        }
        if (mode == 204) {
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 201);
        }
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{
            'myAnswer': <String, dynamic>{
              'answerId': 'ans-9',
              'selectedOptionKey': 'respect',
              'selectedOptionLabel': 'Respect',
              'textResponse': 'Essentiel.',
              'submittedAt': '2026-11-28T11:00:00.000Z',
            },
            'tierNumber': 3,
            'tierStatus': 'COMPLETED',
            'myAnsweredCount': 5,
            'totalQuestions': 5,
            'justRevealed': true,
            'nextTierUnlocked': true,
            'unlockedTierNumber': 4,
          },
          statusCode: 201,
        );
      });

      final outcome = await repo.submitAnswer(
        const SubmitAnswerInput(
          journeyId: 'j-1',
          tierNumber: 3,
          journeyQuestionId: 'q-1',
          selectedOptionKey: 'respect',
          textResponse: 'Essentiel.',
        ),
      );
      expect(sentBody?['selectedOptionKey'], 'respect');
      expect(sentBody?['textResponse'], 'Essentiel.');
      expect(outcome.justRevealed, isTrue);
      expect(outcome.nextTierUnlocked, isTrue);
      expect(outcome.unlockedTierNumber, 4);
      expect(outcome.tierStatus, TierStatus.completed);

      mode = 409;
      await expectLater(
        () => repo.submitAnswer(
          const SubmitAnswerInput(
            journeyId: 'j-1',
            tierNumber: 3,
            journeyQuestionId: 'q-1',
            selectedOptionKey: 'respect',
          ),
        ),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.alreadyAnswered,
          ),
        ),
      );

      mode = 204;
      await expectLater(
        () => repo.submitAnswer(
          const SubmitAnswerInput(
            journeyId: 'j-1',
            tierNumber: 3,
            journeyQuestionId: 'q-1',
            selectedOptionKey: 'respect',
          ),
        ),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('getMyIdentity returns identity on 200 and null on 404/500', () async {
      var profileStatus = 200;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/profile/me');
        if (profileStatus == 404) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{'statusCode': 404, 'errorCode': 'NOT_FOUND'},
            statusCode: 404,
          );
        }
        if (profileStatus == 500) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{'statusCode': 500, 'errorCode': 'INTERNAL_ERROR'},
            statusCode: 500,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'userId': '11111111-1111-4111-8111-111111111111',
          'displayName': 'Sarah',
          'countryCode': 'FR',
          'hasCoordinates': false,
          'age': 28,
          'gender': 'WOMAN',
          'seekingGenders': <String>['MAN'],
          'relationshipMode': 'DATING',
          'faithPreference': 'WITH_FAITH',
          'intentions': <String>['serious'],
          'values': <String>['respect'],
          'ageRangeMin': 25,
          'ageRangeMax': 35,
          'isDiscoverable': true,
          'updatedAt': '2026-11-28T10:00:00.000Z',
        });
      });

      final me = await repo.getMyIdentity();
      expect(me?.displayName, 'Sarah');

      profileStatus = 404;
      expect(await repo.getMyIdentity(), isNull);

      profileStatus = 500;
      expect(await repo.getMyIdentity(), isNull);
    });

    test('JourneyMapper handles all enum variants and WebSocket event parsers (R1)', () {
      expect(
        JourneyMapper.mapMode(api.MatchMode.unknownDefaultOpenApi),
        JourneyMode.unknown,
      );
      expect(
        JourneyMapper.mapFaithMode(api.FaithPreference.unknownDefaultOpenApi),
        JourneyFaithMode.unknown,
      );
      expect(
        JourneyMapper.mapJourneyStatus(api.JourneyStatus.COMPLETED),
        JourneyStatus.completed,
      );
      expect(
        JourneyMapper.mapJourneyStatus(api.JourneyStatus.UNMATCHED),
        JourneyStatus.unmatched,
      );
      expect(
        JourneyMapper.mapJourneyStatus(api.JourneyStatus.BLOCKED),
        JourneyStatus.blocked,
      );
      expect(
        JourneyMapper.mapJourneyStatus(api.JourneyStatus.unknownDefaultOpenApi),
        JourneyStatus.unknown,
      );
      expect(
        JourneyMapper.mapTierStatus(api.TierStatus.unknownDefaultOpenApi),
        TierStatus.unknown,
      );
      expect(
        JourneyMapper.mapCategory(api.QuestionCategory.DAILY_LIFE),
        QuestionCategory.dailyLife,
      );
      expect(
        JourneyMapper.mapCategory(api.QuestionCategory.RELATIONSHIP_VISION),
        QuestionCategory.relationshipVision,
      );
      expect(
        JourneyMapper.mapCategory(api.QuestionCategory.FAITH_AND_MEANING),
        QuestionCategory.faithAndMeaning,
      );
      expect(
        JourneyMapper.mapCategory(api.QuestionCategory.FUTURE_PLANS),
        QuestionCategory.futurePlans,
      );
      expect(
        JourneyMapper.mapCategory(api.QuestionCategory.unknownDefaultOpenApi),
        QuestionCategory.unknown,
      );
      expect(
        JourneyMapper.mapQuestionType(api.QuestionType.OPEN_TEXT),
        JourneyQuestionType.openText,
      );
      expect(
        JourneyMapper.mapQuestionType(api.QuestionType.unknownDefaultOpenApi),
        JourneyQuestionType.unknown,
      );

      // WebSocket payloads
      final partnerEv = JourneyMapper.parsePartnerAnsweredEvent(<String, dynamic>{
        'journeyId': 'j-1',
        'tierNumber': 3,
        'actorAnsweredCount': '4',
        'totalQuestions': 5.0,
        'actorCompletedTier': false,
        'occurredAt': '2026-11-28T10:32:00.000Z',
      });
      expect(partnerEv?.actorAnsweredCount, 4);
      expect(partnerEv?.totalQuestions, 5);
      expect(
        JourneyMapper.parsePartnerAnsweredEvent('invalid'),
        isNull,
      );
      expect(
        JourneyMapper.parsePartnerAnsweredEvent(<String, dynamic>{'journeyId': ''}),
        isNull,
      );

      final revealEv = JourneyMapper.parseTierRevealedEvent(<String, dynamic>{
        'journeyId': 'j-1',
        'tierNumber': 3,
        'unlockedTierNumber': 4,
        'journeyCompleted': false,
        'summaryStatus': 'READY',
        'revealedAt': '2026-11-28T10:33:10.000Z',
      });
      expect(revealEv?.unlockedTierNumber, 4);
      expect(revealEv?.summaryStatus, JourneySummaryStatus.ready);
      expect(JourneyMapper.parseTierRevealedEvent(null), isNull);
      expect(
        JourneyMapper.parseTierRevealedEvent(<String, dynamic>{'journeyId': 'j-1'}),
        isNull,
      );

      final statusEv = JourneyMapper.parseStatusChangedEvent(<String, dynamic>{
        'journeyId': 'j-1',
        'status': 'BLOCKED',
        'changedAt': '2026-11-28T10:40:00.000Z',
      });
      expect(statusEv?.status, JourneyStatus.blocked);
      expect(JourneyMapper.parseStatusChangedEvent(123), isNull);
      expect(
        JourneyMapper.parseStatusChangedEvent(<String, dynamic>{'journeyId': 'j-1'}),
        isNull,
      );
    });

    test('JourneyRealtimeDataSource subscribes, filters by journeyId, reconnects and disposes cleanly', () async {
      final datasource = JourneyRealtimeDataSource(socketClient: fakeSocket);
      final received = <JourneyRealtimeEvent>[];
      final sub = datasource.watchJourneyEvents('j-1').listen(received.add);

      await datasource.subscribe('j-1');
      await Future<void>.delayed(Duration.zero);
      expect(fakeSocket.connectCalls, 1);
      expect(fakeSocket.emittedWithAck.last.$1, 'journey.subscribe');
      expect(
        fakeSocket.emittedWithAck.last.$2,
        <String, Object?>{'journeyId': 'j-1'},
      );

      // Event for another journey is filtered out
      fakeSocket.dispatchServerEvent('journey.partner_answered', <String, dynamic>{
        'journeyId': 'j-other',
        'tierNumber': 1,
        'actorAnsweredCount': 2,
        'totalQuestions': 5,
        'actorCompletedTier': false,
        'occurredAt': '2026-11-28T10:32:00.000Z',
      });

      // Events for j-1 are emitted
      fakeSocket.dispatchServerEvent('journey.partner_answered', <String, dynamic>{
        'journeyId': 'j-1',
        'tierNumber': 2,
        'actorAnsweredCount': 3,
        'totalQuestions': 5,
        'actorCompletedTier': false,
        'occurredAt': '2026-11-28T10:32:00.000Z',
      });
      fakeSocket.dispatchServerEvent('journey.tier_revealed', <String, dynamic>{
        'journeyId': 'j-1',
        'tierNumber': 2,
        'unlockedTierNumber': 3,
        'journeyCompleted': false,
        'summaryStatus': 'PENDING',
        'revealedAt': '2026-11-28T10:33:00.000Z',
      });
      fakeSocket.dispatchServerEvent('journey.status_changed', <String, dynamic>{
        'journeyId': 'j-1',
        'status': 'UNMATCHED',
        'changedAt': '2026-11-28T10:40:00.000Z',
      });

      await Future<void>.delayed(Duration.zero);
      expect(received.length, 3);
      expect(received[0], isA<PartnerAnsweredRealtimeEvent>());
      expect(received[1], isA<TierRevealedRealtimeEvent>());
      expect(received[2], isA<JourneyStatusChangedRealtimeEvent>());

      // Simulate reconnect re-subscribing
      fakeSocket.setDisconnected();
      fakeSocket.setConnected();
      await Future<void>.delayed(Duration.zero);
      expect(
        fakeSocket.emittedWithAck.where((e) => e.$1 == 'journey.subscribe').length,
        2,
      );

      // Switching journey unsubscribes previous one
      await datasource.subscribe('j-2');
      expect(
        fakeSocket.emittedWithAck.any(
          (e) =>
              e.$1 == 'journey.unsubscribe' &&
              (e.$2 as Map<String, Object?>)['journeyId'] == 'j-1',
        ),
        isTrue,
      );

      await sub.cancel();
      await datasource.dispose();
    });

    test('JourneyRealtimeDataSource does not mark handlers attached while disconnected and attaches on connect', () async {
      fakeSocket.stayDisconnectedOnConnect = true;
      final datasource = JourneyRealtimeDataSource(socketClient: fakeSocket);
      final received = <JourneyRealtimeEvent>[];
      final sub = datasource.watchJourneyEvents('j-9').listen(received.add);

      await datasource.subscribe('j-9');
      expect(fakeSocket.status, SocketConnectionStatus.disconnected);
      expect(fakeSocket.handlers, isEmpty);
      expect(fakeSocket.emittedWithAck, isEmpty);

      // Once socket later connects, handlers attach and subscribe is emitted
      fakeSocket.setConnected();
      await Future<void>.delayed(Duration.zero);

      expect(fakeSocket.handlers['journey.partner_answered']?.length, 1);
      expect(fakeSocket.handlers['journey.tier_revealed']?.length, 1);
      expect(fakeSocket.handlers['journey.status_changed']?.length, 1);
      expect(fakeSocket.emittedWithAck.last.$1, 'journey.subscribe');

      fakeSocket.dispatchServerEvent('journey.partner_answered', <String, dynamic>{
        'journeyId': 'j-9',
        'tierNumber': 1,
        'actorAnsweredCount': 1,
        'totalQuestions': 5,
        'actorCompletedTier': false,
        'occurredAt': '2026-11-28T10:32:00.000Z',
      });
      await Future<void>.delayed(Duration.zero);
      expect(received.length, 1);

      await sub.cancel();
      await datasource.dispose();
    });

    test('journeyDataProviders construct datasources and repository cleanly', () {
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = MockDioHttpClientAdapter(
          (_, _) async => MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{},
          ),
        );
      final dioClient = DioClient(tokenStorage: tokenStorage, dio: dio);
      final container = ProviderContainer(
        overrides: <Override>[
          dioClientProvider.overrideWithValue(dioClient),
          oanyehApiProvider.overrideWithValue(api.OanyehApi(dio: dioClient.dio)),
          socketClientProvider.overrideWithValue(fakeSocket),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(journeyRemoteDataSourceProvider),
        isA<JourneyRemoteDataSource>(),
      );
      expect(
        container.read(journeyRealtimeDataSourceProvider),
        isA<JourneyRealtimeDataSource>(),
      );
      expect(
        container.read(journeyRepositoryProvider),
        isA<JourneyRepositoryImpl>(),
      );
    });
  });
}
