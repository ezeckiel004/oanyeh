import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/core_providers.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/realtime/socket_client.dart';
import 'package:oanyeh/features/revelation/data/datasources/revelation_realtime_datasource.dart';
import 'package:oanyeh/features/revelation/data/datasources/revelation_remote_datasource.dart';
import 'package:oanyeh/features/revelation/data/mappers/revelation_mapper.dart';
import 'package:oanyeh/features/revelation/data/repositories/revelation_repository_impl.dart';
import 'package:oanyeh/features/revelation/data/revelation_data_providers.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_enums.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_realtime_event.dart';
import 'package:oanyeh_api/oanyeh_api.dart' as api;

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

class FakeRevelationSocketClient extends SocketClient {
  FakeRevelationSocketClient({required super.tokenStorage});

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

void main() {
  group(
    'RevelationMapper, datasources & RevelationRepositoryImpl',
    () {
      late InMemoryTokenStorage tokenStorage;
      late FakeRevelationSocketClient fakeSocket;

      RevelationRepositoryImpl createRepo(MockHttpHandler handler) {
        final adapter = MockDioHttpClientAdapter(handler);
        final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
          ..httpClientAdapter = adapter;
        final dioClient = DioClient(
          tokenStorage: tokenStorage,
          dio: dio,
        );
        final apiClient = api.OanyehApi(dio: dioClient.dio);
        final remote = RevelationRemoteDataSource(
          dioClient: dioClient,
          api: apiClient,
        );
        final realtime = RevelationRealtimeDataSource(socketClient: fakeSocket);
        return RevelationRepositoryImpl(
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
        fakeSocket = FakeRevelationSocketClient(tokenStorage: tokenStorage);
      });

      tearDown(() async {
        await fakeSocket.dispose();
      });

      test('getTierRevelation maps sorted pairs and handles 403 TIER_NOT_REVEALED and empty body', () async {
        var mode = 200;
        final repo = createRepo((RequestOptions options, int _) async {
          expect(options.method, 'GET');
          expect(
            options.path,
            '/api/v1/journeys/j-1/tiers/3/revelation',
          );
          if (mode == 403) {
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'statusCode': 403,
                'errorCode': 'TIER_NOT_REVEALED',
                'message': 'Non révélé',
              },
              statusCode: 403,
            );
          }
          if (mode == 204) {
            return MockDioHttpClientAdapter.jsonResponse(null);
          }
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'journeyId': 'j-1',
            'tierNumber': 3,
            'totalTiers': 5,
            'revealedAt': '2026-11-28T10:33:10.000Z',
            'nextTierUnlocked': true,
            'nextTierNumber': 4,
            'items': <Map<String, dynamic>>[
              <String, dynamic>{
                'journeyQuestionId': 'jq-2',
                'orderIndex': 2,
                'category': 'COMMUNICATION',
                'promptText': 'Comment dialoguer ?',
                'myAnswer': <String, dynamic>{
                  'answerId': 'a-2',
                  'selectedOptionKey': 'calm',
                  'selectedOptionLabel': 'Dialogue calme',
                  'textResponse': null,
                  'submittedAt': '2026-11-28T10:20:00.000Z',
                },
                'partnerAnswer': <String, dynamic>{
                  'answerId': 'b-2',
                  'selectedOptionKey': 'listen',
                  'selectedOptionLabel': 'Écoute active',
                  'textResponse': 'Prendre le temps d\'écouter.',
                  'submittedAt': '2026-11-28T10:30:00.000Z',
                },
              },
              <String, dynamic>{
                'journeyQuestionId': 'jq-1',
                'orderIndex': 1,
                'category': 'VALUES',
                'promptText': 'Qu\'est-ce qui compte le plus ?',
                'myAnswer': <String, dynamic>{
                  'answerId': 'a-1',
                  'selectedOptionKey': 'communication',
                  'selectedOptionLabel': 'Communication',
                  'textResponse':
                      'La communication, pour qu\'on ne se taise jamais sur l\'essentiel.',
                  'submittedAt': '2026-11-28T10:15:00.000Z',
                },
                'partnerAnswer': <String, dynamic>{
                  'answerId': 'b-1',
                  'selectedOptionKey': 'respect',
                  'selectedOptionLabel': 'Respect',
                  'textResponse':
                      'Le respect : on peut tout se dire quand il est là.',
                  'submittedAt': '2026-11-28T10:25:00.000Z',
                },
              },
            ],
          });
        });

        final rev = await repo.getTierRevelation(
          journeyId: 'j-1',
          tierNumber: 3,
        );
        expect(rev.tierNumber, 3);
        expect(rev.nextTierUnlocked, isTrue);
        expect(rev.nextTierNumber, 4);
        // Sorted by orderIndex ascending
        expect(rev.items.first.journeyQuestionId, 'jq-1');
        expect(rev.items.last.journeyQuestionId, 'jq-2');
        expect(
          rev.items.first.partnerAnswer.textResponse,
          'Le respect : on peut tout se dire quand il est là.',
        );

        mode = 403;
        await expectLater(
          () => repo.getTierRevelation(journeyId: 'j-1', tierNumber: 3),
          throwsA(
            isA<ApiFailure>().having(
              (ApiFailure f) => f.code,
              'code',
              ApiErrorCode.tierNotRevealed,
            ),
          ),
        );

        mode = 204;
        await expectLater(
          () => repo.getTierRevelation(journeyId: 'j-1', tierNumber: 3),
          throwsA(isA<UnexpectedFailure>()),
        );
      });

      test('getTierSummary maps PENDING, READY, FAILED and handles 403 / empty body', () async {
        var mode = 'READY';
        final repo = createRepo((RequestOptions options, int _) async {
          expect(options.method, 'GET');
          expect(options.path, '/api/v1/journeys/j-1/tiers/3/summary');
          if (mode == '403') {
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'statusCode': 403,
                'errorCode': 'TIER_NOT_REVEALED',
              },
              statusCode: 403,
            );
          }
          if (mode == 'EMPTY') {
            return MockDioHttpClientAdapter.jsonResponse(null);
          }
          if (mode == 'PENDING') {
            return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
              'journeyId': 'j-1',
              'tierNumber': 3,
              'status': 'PENDING',
              'source': 'HEURISTIC_FALLBACK',
              'sharedPoints': <String>[],
              'topicsToExplore': <String>[],
              'suggestedIcebreakers': <String>[],
              'convergencePercentage': null,
              'generatedAt': null,
            });
          }
          if (mode == 'FAILED') {
            return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
              'journeyId': 'j-1',
              'tierNumber': 3,
              'status': 'FAILED',
              'source': 'HEURISTIC_FALLBACK',
              'sharedPoints': <String>[],
              'topicsToExplore': <String>[],
              'suggestedIcebreakers': <String>[],
            });
          }
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'journeyId': 'j-1',
            'tierNumber': 3,
            'status': 'READY',
            'source': 'AI_EXTERNAL',
            'headline': 'Beaucoup en commun',
            'summaryText':
                'Vous valorisez tous deux le dialogue et la considération.',
            'sharedPoints': <String>['Dialogue sincère', 'Respect mutuel'],
            'topicsToExplore': <String>['Famille', 'Finances', 'Vision à 5 ans'],
            'suggestedIcebreakers': <String>[
              'Comment imaginez-vous vos moments de calme à deux ?',
            ],
            'convergencePercentage': 75,
            'generatedAt': '2026-11-28T10:33:14.000Z',
          });
        });

        final ready = await repo.getTierSummary(journeyId: 'j-1', tierNumber: 3);
        expect(ready.status, RevelationSummaryStatus.ready);
        expect(ready.source, RevelationSummarySource.aiExternal);
        expect(ready.convergencePercentage, 75);
        expect(ready.headline, 'Beaucoup en commun');
        expect(ready.topicsToExplore, <String>[
          'Famille',
          'Finances',
          'Vision à 5 ans',
        ]);

        mode = 'PENDING';
        final pending = await repo.getTierSummary(journeyId: 'j-1', tierNumber: 3);
        expect(pending.status, RevelationSummaryStatus.pending);
        expect(pending.convergencePercentage, isNull);

        mode = 'FAILED';
        final failed = await repo.getTierSummary(journeyId: 'j-1', tierNumber: 3);
        expect(failed.status, RevelationSummaryStatus.failed);

        mode = '403';
        await expectLater(
          () => repo.getTierSummary(journeyId: 'j-1', tierNumber: 3),
          throwsA(
            isA<ApiFailure>().having(
              (ApiFailure f) => f.code,
              'code',
              ApiErrorCode.tierNotRevealed,
            ),
          ),
        );

        mode = 'EMPTY';
        await expectLater(
          () => repo.getTierSummary(journeyId: 'j-1', tierNumber: 3),
          throwsA(isA<UnexpectedFailure>()),
        );
      });

      test('getParticipants resolves names safely and returns null on failures', () async {
        var failAll = false;
        final repo = createRepo((RequestOptions options, int _) async {
          if (failAll) {
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{'statusCode': 404, 'errorCode': 'NOT_FOUND'},
              statusCode: 404,
            );
          }
          if (options.path == '/api/v1/profile/me') {
            return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
              'userId': 'u-1',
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
          }
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'journeyId': 'j-1',
            'matchId': 'm-1',
            'mode': 'DATING',
            'faithMode': 'WITH_FAITH',
            'status': 'ACTIVE',
            'currentTierNumber': 3,
            'totalTiers': 5,
            'partner': <String, dynamic>{
              'userId': 'u-2',
              'displayName': 'David',
              'age': 31,
              'city': 'Lyon',
              'countryCode': 'FR',
              'distanceKm': 5,
              'bio': 'Attentif',
              'avatarUrl': null,
              'relationshipMode': 'DATING',
              'faithPreference': 'WITH_FAITH',
              'intentions': <String>['serious'],
              'values': <String>['respect'],
            },
            'tiers': <Map<String, dynamic>>[],
            'startedAt': '2026-11-26T10:00:00.000Z',
          });
        });

        final participants = await repo.getParticipants('j-1');
        expect(participants?.myDisplayName, 'Sarah');
        expect(participants?.partnerDisplayName, 'David');
        expect(participants?.journeyStatus, RevelationJourneyStatus.active);

        failAll = true;
        expect(await repo.getParticipants('j-1'), isNull);
      });

      test('RevelationMapper handles all enum variants and WebSocket parsers', () {
        expect(
          RevelationMapper.mapCategory(api.QuestionCategory.DAILY_LIFE),
          RevelationQuestionCategory.dailyLife,
        );
        expect(
          RevelationMapper.mapCategory(api.QuestionCategory.RELATIONSHIP_VISION),
          RevelationQuestionCategory.relationshipVision,
        );
        expect(
          RevelationMapper.mapCategory(api.QuestionCategory.FAITH_AND_MEANING),
          RevelationQuestionCategory.faithAndMeaning,
        );
        expect(
          RevelationMapper.mapCategory(api.QuestionCategory.FUTURE_PLANS),
          RevelationQuestionCategory.futurePlans,
        );
        expect(
          RevelationMapper.mapCategory(api.QuestionCategory.unknownDefaultOpenApi),
          RevelationQuestionCategory.unknown,
        );
        expect(
          RevelationMapper.mapSummaryStatus(api.SummaryStatus.unknownDefaultOpenApi),
          RevelationSummaryStatus.unknown,
        );
        expect(
          RevelationMapper.mapSummarySource(api.SummarySource.unknownDefaultOpenApi),
          RevelationSummarySource.unknown,
        );
        expect(
          RevelationMapper.mapJourneyStatus(api.JourneyStatus.COMPLETED),
          RevelationJourneyStatus.completed,
        );
        expect(
          RevelationMapper.mapJourneyStatus(api.JourneyStatus.UNMATCHED),
          RevelationJourneyStatus.unmatched,
        );
        expect(
          RevelationMapper.mapJourneyStatus(api.JourneyStatus.BLOCKED),
          RevelationJourneyStatus.blocked,
        );
        expect(
          RevelationMapper.mapJourneyStatus(api.JourneyStatus.unknownDefaultOpenApi),
          RevelationJourneyStatus.unknown,
        );

        final readyEvent = RevelationMapper.parseSummaryReadyEvent(<String, dynamic>{
          'journeyId': 'j-1',
          'tierNumber': '3',
          'summaryStatus': 'READY',
          'readyAt': '2026-11-28T10:33:14.000Z',
        });
        expect(readyEvent?.tierNumber, 3);
        expect(readyEvent?.summaryStatus, RevelationSummaryStatus.ready);
        expect(RevelationMapper.parseSummaryReadyEvent('bad'), isNull);
        expect(
          RevelationMapper.parseSummaryReadyEvent(<String, dynamic>{'journeyId': ''}),
          isNull,
        );

        final statusEvent = RevelationMapper.parseStatusChangedEvent(<String, dynamic>{
          'journeyId': 'j-1',
          'status': 'UNMATCHED',
          'changedAt': '2026-11-28T10:40:00.000Z',
        });
        expect(statusEvent?.status, RevelationJourneyStatus.unmatched);
        expect(RevelationMapper.parseStatusChangedEvent(123), isNull);
        expect(
          RevelationMapper.parseStatusChangedEvent(<String, dynamic>{'journeyId': 'j-1'}),
          isNull,
        );
      });

      test('RevelationRealtimeDataSource subscribes, filters, reconnects and disposes', () async {
        final datasource = RevelationRealtimeDataSource(socketClient: fakeSocket);
        final events = <RevelationRealtimeEvent>[];
        final sub = datasource.watchRevelationEvents('j-1').listen(events.add);

        await datasource.subscribe('j-1');
        await Future<void>.delayed(Duration.zero);
        expect(fakeSocket.connectCalls, 1);
        expect(fakeSocket.emittedWithAck.last.$1, 'journey.subscribe');

        fakeSocket.dispatchServerEvent('journey.summary_ready', <String, dynamic>{
          'journeyId': 'j-other',
          'tierNumber': 3,
          'summaryStatus': 'READY',
          'readyAt': '2026-11-28T10:33:14.000Z',
        });
        fakeSocket.dispatchServerEvent('journey.summary_ready', <String, dynamic>{
          'journeyId': 'j-1',
          'tierNumber': 3,
          'summaryStatus': 'READY',
          'readyAt': '2026-11-28T10:33:14.000Z',
        });
        fakeSocket.dispatchServerEvent('journey.status_changed', <String, dynamic>{
          'journeyId': 'j-1',
          'status': 'BLOCKED',
          'changedAt': '2026-11-28T10:40:00.000Z',
        });

        await Future<void>.delayed(Duration.zero);
        expect(events.length, 2);
        expect(events[0], isA<SummaryReadyRealtimeEvent>());
        expect(events[1], isA<RevelationStatusChangedRealtimeEvent>());

        fakeSocket.setDisconnected();
        fakeSocket.setConnected();
        await Future<void>.delayed(Duration.zero);
        expect(
          fakeSocket.emittedWithAck
              .where((e) => e.$1 == 'journey.subscribe')
              .length,
          2,
        );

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

      test('revelationDataProviders construct datasources and repository cleanly', () {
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
          container.read(revelationRemoteDataSourceProvider),
          isA<RevelationRemoteDataSource>(),
        );
        expect(
          container.read(revelationRealtimeDataSourceProvider),
          isA<RevelationRealtimeDataSource>(),
        );
        expect(
          container.read(revelationRepositoryProvider),
          isA<RevelationRepositoryImpl>(),
        );
      });
    },
  );
}
