import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/core_providers.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/discovery/data/datasources/discovery_remote_datasource.dart';
import 'package:oanyeh/features/discovery/data/discovery_data_providers.dart';
import 'package:oanyeh/features/discovery/data/mappers/discovery_mapper.dart';
import 'package:oanyeh/features/discovery/data/repositories/discovery_repository_impl.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_enums.dart';
import 'package:oanyeh/features/discovery/domain/entities/match_entities.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

void main() {
  group('DiscoveryMapper & DiscoveryRepositoryImpl', () {
    late InMemoryTokenStorage tokenStorage;

    DiscoveryRepositoryImpl createRepo(MockHttpHandler handler) {
      final adapter = MockDioHttpClientAdapter(handler);
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = adapter;
      final dioClient = DioClient(
        tokenStorage: tokenStorage,
        dio: dio,
      );
      final api = OanyehApi(dio: dioClient.dio);
      final dataSource = DiscoveryRemoteDataSource(
        dioClient: dioClient,
        api: api,
      );
      return DiscoveryRepositoryImpl(remoteDataSource: dataSource);
    }

    setUp(() async {
      tokenStorage = InMemoryTokenStorage();
      await tokenStorage.saveTokens(
        accessToken: 'jwt-access',
        refreshToken: 'jwt-refresh',
      );
    });

    test('getDailySuggestions supports COUNTRY default, clamped RADIUS, and empty body error', () async {
      var returnEmpty = false;
      final recordedQueries = <Map<String, dynamic>>[];

      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/matching/suggestions');
        expect(options.method, 'GET');
        recordedQueries.add(Map<String, dynamic>.from(options.queryParameters));
        if (returnEmpty) {
          return MockDioHttpClientAdapter.jsonResponse(null);
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'suggestionDateUtc': '2026-11-28',
          'dailyLimit': 5,
          'remainingQuota': 4,
          'items': <Map<String, dynamic>>[
            <String, dynamic>{
              'suggestionId': 'aaaaaaaa-aaaa-4aaa-8aaa-aaaaaaaaaaaa',
              'rank': 1,
              'reasonTags': <String>['Même intention', 'Lyon'],
              'decided': false,
              'profile': <String, dynamic>{
                'userId': 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
                'displayName': 'David',
                'age': 31,
                'city': 'Lyon',
                'countryCode': 'FR',
                'distanceKm': 14,
                'bio': 'Curieux et attentif.',
                'avatarUrl': null,
                'relationshipMode': 'BOTH',
                'faithPreference': 'WITH_FAITH',
                'intentions': <String>['Relation sérieuse'],
                'values': <String>['Honnêteté', 'Bienveillance'],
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
      });

      final countryPage = await repo.getDailySuggestions();
      expect(countryPage.dailyLimit, 5);
      expect(countryPage.remainingQuota, 4);
      expect(countryPage.items.length, 1);
      expect(countryPage.items.single.profile.displayName, 'David');
      expect(countryPage.items.single.profile.distanceKm, 14);
      expect(
        countryPage.items.single.profile.relationshipMode,
        DiscoveryRelationshipMode.both,
      );
      expect(
        countryPage.items.single.profile.faithPreference,
        DiscoveryFaithPreference.withFaith,
      );
      expect(recordedQueries.last['locationMode'].toString(), 'COUNTRY');
      expect(recordedQueries.last.containsKey('radiusKm'), isFalse);

      await repo.getDailySuggestions(
        page: 2,
        limit: 10,
        locationMode: DiscoveryLocationMode.radius,
        radiusKm: 900,
      );
      expect(recordedQueries.last['page'], 2);
      expect(recordedQueries.last['limit'], 10);
      expect(recordedQueries.last['locationMode'].toString(), 'RADIUS');
      expect(recordedQueries.last['radiusKm'], 500);

      returnEmpty = true;
      await expectLater(
        () => repo.getDailySuggestions(),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('submitDecision maps INTERESTED mutual match, 429 quota error and empty body', () async {
      Map<String, dynamic>? lastPayload;
      var mode = 201;

      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/matching/decisions');
        expect(options.method, 'POST');
        lastPayload = jsonDecode(options.data as String) as Map<String, dynamic>;

        if (mode == 429) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 429,
              'errorCode': 'DAILY_SUGGESTION_LIMIT_REACHED',
              'message': 'Quota quotidien atteint',
            },
            statusCode: 429,
          );
        }
        if (mode == 204) {
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 201);
        }
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{
            'decision': 'INTERESTED',
            'isMutualMatch': true,
            'matchId': 'cccccccc-cccc-4ccc-8ccc-cccccccccccc',
            'journeyId': 'dddddddd-dddd-4ddd-8ddd-dddddddddddd',
            'conversationId': 'eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee',
          },
          statusCode: 201,
        );
      });

      final outcome = await repo.submitDecision(
        const SubmitDecisionInput(
          targetUserId: 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
          decision: DiscoveryDecisionType.interested,
          mode: DiscoveryMatchMode.friendship,
        ),
      );
      expect(lastPayload?['decision'], 'INTERESTED');
      expect(lastPayload?['mode'], 'FRIENDSHIP');
      expect(outcome.isMutualMatch, isTrue);
      expect(outcome.matchId, 'cccccccc-cccc-4ccc-8ccc-cccccccccccc');
      expect(outcome.journeyId, 'dddddddd-dddd-4ddd-8ddd-dddddddddddd');
      expect(outcome.conversationId, 'eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee');

      mode = 429;
      await expectLater(
        () => repo.submitDecision(
          const SubmitDecisionInput(
            targetUserId: 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
            decision: DiscoveryDecisionType.pass,
            mode: DiscoveryMatchMode.dating,
          ),
        ),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.dailySuggestionLimitReached,
          ),
        ),
      );

      mode = 204;
      await expectLater(
        () => repo.submitDecision(
          const SubmitDecisionInput(
            targetUserId: 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
            decision: DiscoveryDecisionType.pass,
            mode: DiscoveryMatchMode.dating,
          ),
        ),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('listMatches and unmatch map items and handle empty/error responses', () async {
      var returnEmptyMatches = false;
      var failUnmatch = false;

      final repo = createRepo((RequestOptions options, int _) async {
        if (options.path == '/api/v1/matching/matches') {
          expect(options.method, 'GET');
          if (returnEmptyMatches) {
            return MockDioHttpClientAdapter.jsonResponse(null);
          }
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'items': <Map<String, dynamic>>[
              <String, dynamic>{
                'matchId': 'cccccccc-cccc-4ccc-8ccc-cccccccccccc',
                'journeyId': 'dddddddd-dddd-4ddd-8ddd-dddddddddddd',
                'conversationId': 'eeeeeeee-eeee-4eee-8eee-eeeeeeeeeeee',
                'effectiveMode': 'DATING',
                'status': 'ACTIVE',
                'matchedAt': '2026-11-28T10:30:00.000Z',
                'partner': <String, dynamic>{
                  'userId': 'bbbbbbbb-bbbb-4bbb-8bbb-bbbbbbbbbbbb',
                  'displayName': 'David',
                  'age': 31,
                  'city': 'Lyon',
                  'countryCode': 'FR',
                  'distanceKm': null,
                  'bio': 'Doux et curieux.',
                  'avatarUrl': null,
                  'relationshipMode': 'DATING',
                  'faithPreference': 'WITHOUT_FAITH',
                  'intentions': <String>['Relation sérieuse'],
                  'values': <String>['Respect'],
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

        expect(
          options.path,
          '/api/v1/matching/matches/cccccccc-cccc-4ccc-8ccc-cccccccccccc/unmatch',
        );
        expect(options.method, 'POST');
        if (failUnmatch) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 404,
              'errorCode': 'NOT_FOUND',
              'message': 'Match introuvable',
            },
            statusCode: 404,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
      });

      final matchesPage = await repo.listMatches();
      expect(matchesPage.items.length, 1);
      expect(matchesPage.items.single.effectiveMode, DiscoveryMatchMode.dating);
      expect(matchesPage.items.single.status, DiscoveryMatchStatus.active);
      expect(matchesPage.items.single.partner.displayName, 'David');

      await repo.unmatch('cccccccc-cccc-4ccc-8ccc-cccccccccccc');

      failUnmatch = true;
      await expectLater(
        () => repo.unmatch('cccccccc-cccc-4ccc-8ccc-cccccccccccc'),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.notFound,
          ),
        ),
      );

      returnEmptyMatches = true;
      await expectLater(
        () => repo.listMatches(),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('DiscoveryMapper maps all enum variants including unknown fallbacks', () {
      expect(
        DiscoveryMapper.toApiLocationMode(DiscoveryLocationMode.country),
        LocationFilterMode.COUNTRY,
      );
      expect(
        DiscoveryMapper.toApiLocationMode(DiscoveryLocationMode.radius),
        LocationFilterMode.RADIUS,
      );
      expect(
        DiscoveryMapper.toApiLocationMode(DiscoveryLocationMode.unknown),
        LocationFilterMode.COUNTRY,
      );
      expect(
        DiscoveryMapper.mapLocationMode(LocationFilterMode.COUNTRY),
        DiscoveryLocationMode.country,
      );
      expect(
        DiscoveryMapper.mapLocationMode(LocationFilterMode.RADIUS),
        DiscoveryLocationMode.radius,
      );
      expect(
        DiscoveryMapper.mapLocationMode(
          LocationFilterMode.unknownDefaultOpenApi,
        ),
        DiscoveryLocationMode.unknown,
      );

      expect(
        DiscoveryMapper.toApiDecisionType(DiscoveryDecisionType.pass),
        DecisionType.PASS,
      );
      expect(
        DiscoveryMapper.toApiDecisionType(DiscoveryDecisionType.unknown),
        DecisionType.PASS,
      );
      expect(
        DiscoveryMapper.mapDecisionType(DecisionType.PASS),
        DiscoveryDecisionType.pass,
      );
      expect(
        DiscoveryMapper.mapDecisionType(DecisionType.unknownDefaultOpenApi),
        DiscoveryDecisionType.unknown,
      );

      expect(
        DiscoveryMapper.toApiMatchMode(DiscoveryMatchMode.unknown),
        MatchMode.DATING,
      );
      expect(
        DiscoveryMapper.mapMatchMode(MatchMode.FRIENDSHIP),
        DiscoveryMatchMode.friendship,
      );
      expect(
        DiscoveryMapper.mapMatchMode(MatchMode.unknownDefaultOpenApi),
        DiscoveryMatchMode.unknown,
      );

      expect(
        DiscoveryMapper.mapRelationshipMode(RelationshipMode.FRIENDSHIP),
        DiscoveryRelationshipMode.friendship,
      );
      expect(
        DiscoveryMapper.mapRelationshipMode(
          RelationshipMode.unknownDefaultOpenApi,
        ),
        DiscoveryRelationshipMode.unknown,
      );

      expect(
        DiscoveryMapper.mapFaithPreference(
          FaithPreference.unknownDefaultOpenApi,
        ),
        DiscoveryFaithPreference.unknown,
      );

      expect(
        DiscoveryMapper.mapMatchStatus(MatchStatus.UNMATCHED),
        DiscoveryMatchStatus.unmatched,
      );
      expect(
        DiscoveryMapper.mapMatchStatus(MatchStatus.BLOCKED),
        DiscoveryMatchStatus.blocked,
      );
      expect(
        DiscoveryMapper.mapMatchStatus(MatchStatus.unknownDefaultOpenApi),
        DiscoveryMatchStatus.unknown,
      );
    });

    test('discoveryDataProviders construct datasource and repository cleanly', () {
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = MockDioHttpClientAdapter(
          (_, _) async => MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{'items': <Object>[]},
          ),
        );
      final dioClient = DioClient(tokenStorage: tokenStorage, dio: dio);
      final container = ProviderContainer(
        overrides: <Override>[
          dioClientProvider.overrideWithValue(dioClient),
          oanyehApiProvider.overrideWithValue(OanyehApi(dio: dioClient.dio)),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(discoveryRemoteDataSourceProvider),
        isA<DiscoveryRemoteDataSource>(),
      );
      expect(
        container.read(discoveryRepositoryProvider),
        isA<DiscoveryRepositoryImpl>(),
      );
    });

    test('getMyRelationshipMode and getReferenceLabels map profile endpoints with safe fallbacks', () async {
      var profileStatus = 200;
      var refStatus = 200;

      final repo = createRepo((RequestOptions options, int _) async {
        if (options.path == '/api/v1/profile/me') {
          if (profileStatus == 404) {
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'statusCode': 404,
                'errorCode': 'NOT_FOUND',
              },
              statusCode: 404,
            );
          }
          if (profileStatus == 500) {
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'statusCode': 500,
                'errorCode': 'INTERNAL_ERROR',
              },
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
            'relationshipMode': 'FRIENDSHIP',
            'faithPreference': 'WITHOUT_FAITH',
            'intentions': <String>['lasting_friendship'],
            'values': <String>['honesty'],
            'ageRangeMin': 24,
            'ageRangeMax': 36,
            'isDiscoverable': true,
            'updatedAt': '2026-11-28T10:00:00.000Z',
          });
        }

        expect(options.path, '/api/v1/profile/reference-data');
        if (refStatus == 500) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{'statusCode': 500, 'errorCode': 'INTERNAL_ERROR'},
            statusCode: 500,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'intentions': <Map<String, dynamic>>[
            <String, dynamic>{
              'key': 'serious_relationship',
              'label': 'Relation sérieuse',
            },
          ],
          'values': <Map<String, dynamic>>[
            <String, dynamic>{'key': 'honesty', 'label': 'Honnêteté'},
          ],
        });
      });

      expect(
        await repo.getMyRelationshipMode(),
        DiscoveryRelationshipMode.friendship,
      );
      profileStatus = 404;
      expect(await repo.getMyRelationshipMode(), isNull);
      profileStatus = 500;
      expect(await repo.getMyRelationshipMode(), isNull);

      final labels = await repo.getReferenceLabels();
      expect(
        labels.resolveIntention('serious_relationship'),
        'Relation sérieuse',
      );
      expect(labels.resolveValue('honesty'), 'Honnêteté');

      refStatus = 500;
      final fallbackLabels = await repo.getReferenceLabels();
      expect(fallbackLabels.intentions, isEmpty);
      expect(fallbackLabels.values, isEmpty);
    });

    test('getIncomingInterests parses backend incoming-interests payload', () async {
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.method, 'GET');
        expect(options.path, '/api/v1/matching/incoming-interests');
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'total': 1,
          'items': <Map<String, dynamic>>[
            <String, dynamic>{
              'fromUserId': 'cccccccc-cccc-4ccc-8ccc-cccccccccccc',
              'mode': 'DATING',
              'decidedAt': '2026-11-28T11:30:00.000Z',
              'profile': <String, dynamic>{
                'userId': 'cccccccc-cccc-4ccc-8ccc-cccccccccccc',
                'displayName': 'Claire',
                'age': 28,
                'city': 'Paris',
                'countryCode': 'FR',
                'distanceKm': 5,
                'bio': 'Souriante',
                'avatarUrl': null,
                'relationshipMode': 'DATING',
                'faithPreference': 'WITH_FAITH',
                'intentions': <String>['serious_relationship'],
                'values': <String>['honesty'],
              },
            },
          ],
        });
      });

      final items = await repo.getIncomingInterests();
      expect(items, hasLength(1));
      expect(items.single.fromUserId, 'cccccccc-cccc-4ccc-8ccc-cccccccccccc');
      expect(items.single.mode, DiscoveryMatchMode.dating);
      expect(items.single.profile.displayName, 'Claire');
      expect(items.single.profile.city, 'Paris');
    });

    test('searchProfiles calls /api/v1/matching/search and parses results', () async {
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.method, 'GET');
        expect(options.path, '/api/v1/matching/search');
        expect(options.queryParameters['q'], 'Claire');
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'total': 1,
          'items': <Map<String, dynamic>>[
            <String, dynamic>{
              'hasIncomingInterest': true,
              'incomingMode': 'DATING',
              'alreadyDecided': false,
              'alreadyMatched': false,
              'matchId': null,
              'journeyId': null,
              'conversationId': null,
              'profile': <String, dynamic>{
                'userId': 'dddddddd-dddd-4ddd-8ddd-dddddddddddd',
                'displayName': 'Claire',
                'age': 28,
                'city': 'Paris',
                'countryCode': 'FR',
                'distanceKm': 3,
                'bio': null,
                'avatarUrl': null,
                'relationshipMode': 'DATING',
                'faithPreference': 'WITH_FAITH',
                'intentions': <String>[],
                'values': <String>[],
              },
            },
          ],
        });
      });

      expect(await repo.searchProfiles('c'), isEmpty);
      final results = await repo.searchProfiles(' Claire ');
      expect(results, hasLength(1));
      expect(results.single.hasIncomingInterest, isTrue);
      expect(results.single.incomingMode, DiscoveryMatchMode.dating);
      expect(results.single.profile.displayName, 'Claire');
    });
  });
}
