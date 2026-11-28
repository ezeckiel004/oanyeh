import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/core_providers.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/safety/data/datasources/safety_remote_datasource.dart';
import 'package:oanyeh/features/safety/data/mappers/safety_mapper.dart';
import 'package:oanyeh/features/safety/data/repositories/safety_repository_impl.dart';
import 'package:oanyeh/features/safety/data/safety_data_providers.dart';
import 'package:oanyeh/features/safety/domain/entities/delete_account_input.dart';
import 'package:oanyeh/features/safety/domain/entities/report_entities.dart';
import 'package:oanyeh/features/safety/domain/entities/safety_enums.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

void main() {
  group('SafetyMapper & SafetyRepositoryImpl', () {
    late InMemoryTokenStorage tokenStorage;

    SafetyRepositoryImpl createRepo(MockHttpHandler handler) {
      final adapter = MockDioHttpClientAdapter(handler);
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = adapter;
      final dioClient = DioClient(
        tokenStorage: tokenStorage,
        dio: dio,
      );
      final api = OanyehApi(dio: dioClient.dio);
      final dataSource = SafetyRemoteDataSource(
        dioClient: dioClient,
        api: api,
      );
      return SafetyRepositoryImpl(
        remoteDataSource: dataSource,
        tokenStorage: tokenStorage,
      );
    }

    setUp(() async {
      tokenStorage = InMemoryTokenStorage();
      await tokenStorage.saveTokens(
        accessToken: 'jwt-access',
        refreshToken: 'jwt-refresh',
      );
    });

    test('listBlockedUsers, blockUser, and unblockUser call /api/v1/blocks/*', () async {
      var emptyList = false;
      var emptyBlock = false;
      var failUnblock = false;
      Map<String, dynamic>? sentBlockPayload;

      final repo = createRepo((RequestOptions options, int _) async {
        if (options.path == '/api/v1/blocks' && options.method == 'GET') {
          if (emptyList) {
            return MockDioHttpClientAdapter.jsonResponse(null);
          }
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'items': <Map<String, dynamic>>[
              <String, dynamic>{
                'blockedUserId': '22222222-2222-4222-8222-222222222222',
                'displayName': 'David',
                'createdAt': '2026-11-28T10:00:00.000Z',
              },
            ],
          });
        }
        if (options.path == '/api/v1/blocks' && options.method == 'POST') {
          sentBlockPayload =
              jsonDecode(options.data as String) as Map<String, dynamic>;
          if (emptyBlock) {
            return MockDioHttpClientAdapter.jsonResponse(null);
          }
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'blockedUserId': '33333333-3333-4333-8333-333333333333',
              'displayName': 'Marc',
              'createdAt': '2026-11-28T11:00:00.000Z',
            },
            statusCode: 201,
          );
        }
        if (options.path ==
                '/api/v1/blocks/22222222-2222-4222-8222-222222222222' &&
            options.method == 'DELETE') {
          if (failUnblock) {
            return MockDioHttpClientAdapter.jsonResponse(
              <String, dynamic>{
                'statusCode': 404,
                'errorCode': 'NOT_FOUND',
                'message': 'Blocage introuvable',
              },
              statusCode: 404,
            );
          }
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
        }
        throw StateError('Unexpected route: ${options.method} ${options.path}');
      });

      final blocked = await repo.listBlockedUsers();
      expect(blocked.length, 1);
      expect(blocked.single.displayName, 'David');

      final added = await repo.blockUser(
        ' 33333333-3333-4333-8333-333333333333 ',
      );
      expect(
        sentBlockPayload?['blockedUserId'],
        '33333333-3333-4333-8333-333333333333',
      );
      expect(added.displayName, 'Marc');

      await repo.unblockUser(' 22222222-2222-4222-8222-222222222222 ');

      emptyList = true;
      await expectLater(repo.listBlockedUsers, throwsA(isA<UnexpectedFailure>()));

      emptyBlock = true;
      await expectLater(
        () => repo.blockUser('33333333-3333-4333-8333-333333333333'),
        throwsA(isA<UnexpectedFailure>()),
      );

      failUnblock = true;
      await expectLater(
        () => repo.unblockUser('22222222-2222-4222-8222-222222222222'),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.notFound,
          ),
        ),
      );
    });

    test('createReport posts normalized payload and handles R1 403 / empty body', () async {
      Map<String, dynamic>? sentPayload;
      var mode = 201;

      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/safety/reports');
        expect(options.method, 'POST');
        sentPayload = jsonDecode(options.data as String) as Map<String, dynamic>;

        if (mode == 403) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 403,
              'errorCode': 'TIER_NOT_REVEALED',
              'message': 'Palier non révélé',
            },
            statusCode: 403,
          );
        }
        if (mode == 204) {
          return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 201);
        }
        return MockDioHttpClientAdapter.jsonResponse(
          <String, dynamic>{
            'reportId': '99999999-9999-4999-8999-999999999999',
            'status': 'OPEN',
            'blocked': true,
            'createdAt': '2026-11-28T12:00:00.000Z',
          },
          statusCode: 201,
        );
      });

      final created = await repo.createReport(
        const CreateReportInput(
          reportedUserId: ' 22222222-2222-4222-8222-222222222222 ',
          contextType: ReportContextTypeOption.chatMessage,
          contextId: '   ',
          reason: ReportReasonOption.harassment,
          details: '  Message insistant  ',
          alsoBlock: true,
        ),
      );

      expect(
        sentPayload?['reportedUserId'],
        '22222222-2222-4222-8222-222222222222',
      );
      expect(sentPayload?['contextType'], 'CHAT_MESSAGE');
      expect(sentPayload?.containsKey('contextId'), isFalse);
      expect(sentPayload?['reason'], 'HARASSMENT');
      expect(sentPayload?['details'], 'Message insistant');
      expect(sentPayload?['alsoBlock'], isTrue);

      expect(created.reportId, '99999999-9999-4999-8999-999999999999');
      expect(created.status, ReportStatusValue.open);
      expect(created.blocked, isTrue);

      mode = 403;
      await expectLater(
        () => repo.createReport(
          const CreateReportInput(
            reportedUserId: '22222222-2222-4222-8222-222222222222',
            contextType: ReportContextTypeOption.journeyAnswer,
            reason: ReportReasonOption.other,
          ),
        ),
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
        () => repo.createReport(
          const CreateReportInput(
            reportedUserId: '22222222-2222-4222-8222-222222222222',
            contextType: ReportContextTypeOption.profile,
            reason: ReportReasonOption.spamScam,
          ),
        ),
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('exportMyData maps strictly own user archive (R1 & R4) and handles errors', () async {
      var mode = 200;

      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/safety/account/export');
        expect(options.method, 'GET');
        if (mode == 429) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 429,
              'errorCode': 'RATE_LIMIT_EXCEEDED',
              'message': 'Trop de requêtes',
            },
            statusCode: 429,
          );
        }
        if (mode == 204) {
          return MockDioHttpClientAdapter.jsonResponse(null);
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'exportedAt': '2026-11-28T15:00:00.000Z',
          'account': <String, dynamic>{
            'id': '11111111-1111-4111-8111-111111111111',
            'email': 'sarah@exemple.fr',
            'role': 'USER',
            'status': 'ACTIVE',
            'emailVerified': true,
            'phoneVerified': false,
            'hasCompletedProfile': true,
            'createdAt': '2026-11-01T10:00:00.000Z',
          },
          'profile': <String, dynamic>{
            'userId': '11111111-1111-4111-8111-111111111111',
            'displayName': 'Sarah',
            'bio': 'Authentique',
            'city': 'Lyon',
            'countryCode': 'FR',
            'hasCoordinates': false,
            'searchRadiusKm': null,
            'avatarUrl': null,
            'age': 29,
            'gender': 'WOMAN',
            'seekingGenders': <String>['MAN'],
            'relationshipMode': 'DATING',
            'faithPreference': 'WITHOUT_FAITH',
            'intentions': <String>['serious_relationship'],
            'values': <String>['honesty'],
            'ageRangeMin': 25,
            'ageRangeMax': 35,
            'isDiscoverable': true,
            'updatedAt': '2026-11-20T10:00:00.000Z',
          },
          'consents': <Map<String, dynamic>>[
            <String, dynamic>{
              'consentType': 'TERMS_OF_SERVICE',
              'policyVersion': '2026-11',
              'granted': true,
              'grantedAt': '2026-11-01T10:00:00.000Z',
              'revokedAt': null,
            },
          ],
          'ownAnswers': <Map<String, dynamic>>[
            <String, dynamic>{
              'journeyId': '44444444-4444-4444-8444-444444444444',
              'tierNumber': 1,
              'promptText': 'Votre priorité ?',
              'selectedOptionLabel': 'Dialogue',
              'textResponse': 'Écoute active',
              'submittedAt': '2026-11-25T10:00:00.000Z',
            },
          ],
          'ownMessages': <Map<String, dynamic>>[
            <String, dynamic>{
              'conversationId': '55555555-5555-4555-8555-555555555555',
              'body': 'Ravi de poursuivre ce parcours.',
              'createdAt': '2026-11-26T10:00:00.000Z',
            },
          ],
        });
      });

      final archive = await repo.exportMyData();
      expect(archive.account.email, 'sarah@exemple.fr');
      expect(archive.profile?.displayName, 'Sarah');
      expect(archive.consents.single.consentType, 'TERMS_OF_SERVICE');
      expect(archive.ownAnswers.single.textResponse, 'Écoute active');
      expect(
        archive.ownMessages.single.body,
        'Ravi de poursuivre ce parcours.',
      );

      mode = 429;
      await expectLater(
        repo.exportMyData,
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.rateLimitExceeded,
          ),
        ),
      );

      mode = 204;
      await expectLater(repo.exportMyData, throwsA(isA<UnexpectedFailure>()));
    });

    test('deleteMyAccount clears local tokens only on success', () async {
      Map<String, dynamic>? sentPayload;
      var failAuth = true;

      final repo = createRepo((RequestOptions options, int _) async {
        if (options.path == '/api/v1/auth/refresh' &&
            options.method == 'POST') {
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'accessToken': 'jwt-access-2',
            'refreshToken': 'jwt-refresh-2',
          });
        }
        expect(options.path, '/api/v1/safety/account/delete');
        expect(options.method, 'POST');
        sentPayload = jsonDecode(options.data as String) as Map<String, dynamic>;
        if (failAuth) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 401,
              'errorCode': 'UNAUTHORIZED',
              'message': 'Mot de passe invalide',
            },
            statusCode: 401,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(null, statusCode: 204);
      });

      await expectLater(
        () => repo.deleteMyAccount(
          const DeleteAccountInput(
            currentPassword: 'wrong',
            confirmationText: ' SUPPRIMER ',
          ),
        ),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.unauthorized,
          ),
        ),
      );
      expect(await tokenStorage.hasTokens(), isTrue);

      failAuth = false;
      await repo.deleteMyAccount(
        const DeleteAccountInput(
          currentPassword: 'correct-password',
          confirmationText: ' SUPPRIMER ',
        ),
      );

      expect(sentPayload?['currentPassword'], 'correct-password');
      expect(sentPayload?['confirmationText'], 'SUPPRIMER');
      expect(await tokenStorage.hasTokens(), isFalse);
      expect(await tokenStorage.readAccessToken(), isNull);
      expect(await tokenStorage.readRefreshToken(), isNull);
    });

    test('SafetyMapper maps all enum variants including unknown fallbacks', () {
      expect(
        SafetyMapper.toApiContextType(ReportContextTypeOption.profile),
        ReportContextType.PROFILE,
      );
      expect(
        SafetyMapper.toApiContextType(ReportContextTypeOption.chatMessage),
        ReportContextType.CHAT_MESSAGE,
      );
      expect(
        SafetyMapper.toApiContextType(ReportContextTypeOption.journeyAnswer),
        ReportContextType.JOURNEY_ANSWER,
      );
      expect(
        SafetyMapper.toApiContextType(ReportContextTypeOption.unknown),
        ReportContextType.unknownDefaultOpenApi,
      );

      expect(
        SafetyMapper.mapContextType(ReportContextType.PROFILE),
        ReportContextTypeOption.profile,
      );
      expect(
        SafetyMapper.mapContextType(ReportContextType.CHAT_MESSAGE),
        ReportContextTypeOption.chatMessage,
      );
      expect(
        SafetyMapper.mapContextType(ReportContextType.JOURNEY_ANSWER),
        ReportContextTypeOption.journeyAnswer,
      );
      expect(
        SafetyMapper.mapContextType(ReportContextType.unknownDefaultOpenApi),
        ReportContextTypeOption.unknown,
      );

      expect(
        SafetyMapper.toApiReason(ReportReasonOption.inappropriateContent),
        ReportReason.INAPPROPRIATE_CONTENT,
      );
      expect(
        SafetyMapper.toApiReason(ReportReasonOption.underageSuspected),
        ReportReason.UNDERAGE_SUSPECTED,
      );
      expect(
        SafetyMapper.toApiReason(ReportReasonOption.hateSpeech),
        ReportReason.HATE_SPEECH,
      );
      expect(
        SafetyMapper.toApiReason(ReportReasonOption.unknown),
        ReportReason.unknownDefaultOpenApi,
      );

      expect(
        SafetyMapper.mapReason(ReportReason.HARASSMENT),
        ReportReasonOption.harassment,
      );
      expect(
        SafetyMapper.mapReason(ReportReason.INAPPROPRIATE_CONTENT),
        ReportReasonOption.inappropriateContent,
      );
      expect(
        SafetyMapper.mapReason(ReportReason.UNDERAGE_SUSPECTED),
        ReportReasonOption.underageSuspected,
      );
      expect(
        SafetyMapper.mapReason(ReportReason.SPAM_SCAM),
        ReportReasonOption.spamScam,
      );
      expect(
        SafetyMapper.mapReason(ReportReason.HATE_SPEECH),
        ReportReasonOption.hateSpeech,
      );
      expect(
        SafetyMapper.mapReason(ReportReason.OTHER),
        ReportReasonOption.other,
      );
      expect(
        SafetyMapper.mapReason(ReportReason.unknownDefaultOpenApi),
        ReportReasonOption.unknown,
      );

      expect(
        SafetyMapper.mapReportStatus(ReportStatus.IN_REVIEW),
        ReportStatusValue.inReview,
      );
      expect(
        SafetyMapper.mapReportStatus(ReportStatus.RESOLVED),
        ReportStatusValue.resolved,
      );
      expect(
        SafetyMapper.mapReportStatus(ReportStatus.DISMISSED),
        ReportStatusValue.dismissed,
      );
      expect(
        SafetyMapper.mapReportStatus(ReportStatus.unknownDefaultOpenApi),
        ReportStatusValue.unknown,
      );
    });

    test('safetyDataProviders construct datasource and repository cleanly', () {
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = MockDioHttpClientAdapter(
          (_, _) async => MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{'items': <Object>[]},
          ),
        );
      final dioClient = DioClient(tokenStorage: tokenStorage, dio: dio);
      final container = ProviderContainer(
        overrides: <Override>[
          tokenStorageProvider.overrideWithValue(tokenStorage),
          dioClientProvider.overrideWithValue(dioClient),
          oanyehApiProvider.overrideWithValue(OanyehApi(dio: dioClient.dio)),
        ],
      );
      addTearDown(container.dispose);

      expect(
        container.read(safetyRemoteDataSourceProvider),
        isA<SafetyRemoteDataSource>(),
      );
      expect(
        container.read(safetyRepositoryProvider),
        isA<SafetyRepositoryImpl>(),
      );
    });
  });
}
