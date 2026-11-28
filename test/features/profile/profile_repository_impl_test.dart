import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/api/dio_client.dart';
import 'package:oanyeh/core/core_providers.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:oanyeh/features/profile/data/mappers/profile_mapper.dart';
import 'package:oanyeh/features/profile/data/profile_data_providers.dart';
import 'package:oanyeh/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:oanyeh/features/profile/domain/entities/profile_enums.dart';
import 'package:oanyeh/features/profile/domain/entities/upsert_profile_input.dart';
import 'package:oanyeh/features/profile/domain/entities/user_consent.dart';
import 'package:oanyeh_api/oanyeh_api.dart';

import '../../helpers/in_memory_token_storage.dart';
import '../../helpers/mock_dio_adapter.dart';

void main() {
  group('ProfileMapper & ProfileRepositoryImpl', () {
    late InMemoryTokenStorage tokenStorage;

    ProfileRepositoryImpl createRepo(MockHttpHandler handler) {
      final adapter = MockDioHttpClientAdapter(handler);
      final dio = Dio(BaseOptions(baseUrl: 'http://localhost:3000'))
        ..httpClientAdapter = adapter;
      final dioClient = DioClient(
        tokenStorage: tokenStorage,
        dio: dio,
      );
      final api = OanyehApi(dio: dioClient.dio);
      final dataSource = ProfileRemoteDataSource(
        dioClient: dioClient,
        api: api,
      );
      return ProfileRepositoryImpl(remoteDataSource: dataSource);
    }

    setUp(() async {
      tokenStorage = InMemoryTokenStorage();
      await tokenStorage.saveTokens(
        accessToken: 'jwt-access',
        refreshToken: 'jwt-refresh',
      );
    });

    test('getReferenceData maps values and intentions and handles empty body', () async {
      var returnEmpty = false;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/profile/reference-data');
        expect(options.method, 'GET');
        if (returnEmpty) {
          return MockDioHttpClientAdapter.jsonResponse(null);
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'values': <Map<String, dynamic>>[
            <String, dynamic>{'key': 'honesty', 'label': 'Honnêteté'},
            <String, dynamic>{'key': 'faith', 'label': 'Spiritualité'},
          ],
          'intentions': <Map<String, dynamic>>[
            <String, dynamic>{
              'key': 'serious_relationship',
              'label': 'Relation sérieuse',
            },
          ],
        });
      });

      final catalog = await repo.getReferenceData();
      expect(catalog.values.length, 2);
      expect(catalog.values.first.key, 'honesty');
      expect(catalog.values.first.label, 'Honnêteté');
      expect(catalog.intentions.single.key, 'serious_relationship');

      returnEmpty = true;
      await expectLater(
        repo.getReferenceData,
        throwsA(isA<UnexpectedFailure>()),
      );
    });

    test('getMyProfile maps full profile, returns null on 404, and rethrows 500', () async {
      var mode = 200;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/profile/me');
        expect(options.method, 'GET');
        if (mode == 404) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 404,
              'errorCode': 'NOT_FOUND',
              'message': 'Profil introuvable',
            },
            statusCode: 404,
          );
        }
        if (mode == 500) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 500,
              'errorCode': 'INTERNAL_ERROR',
              'message': 'Erreur serveur',
            },
            statusCode: 500,
          );
        }
        if (mode == 204) {
          return MockDioHttpClientAdapter.jsonResponse(null);
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'userId': '11111111-1111-4111-8111-111111111111',
          'displayName': 'Sarah',
          'bio': 'Passionnée de lecture.',
          'city': 'Lyon',
          'countryCode': 'FR',
          'hasCoordinates': true,
          'searchRadiusKm': 40,
          'avatarUrl': null,
          'age': 28,
          'gender': 'WOMAN',
          'seekingGenders': <String>['MAN', 'NON_BINARY'],
          'relationshipMode': 'BOTH',
          'faithPreference': 'WITH_FAITH',
          'intentions': <String>['serious_relationship'],
          'values': <String>['honesty', 'respect'],
          'ageRangeMin': 24,
          'ageRangeMax': 35,
          'isDiscoverable': true,
          'updatedAt': '2026-11-28T10:30:00.000Z',
        });
      });

      final profile = await repo.getMyProfile();
      expect(profile, isNotNull);
      expect(profile!.displayName, 'Sarah');
      expect(profile.hasCoordinates, isTrue);
      expect(profile.searchRadiusKm, 40);
      expect(profile.gender, ProfileGender.woman);
      expect(
        profile.seekingGenders,
        <ProfileGender>[ProfileGender.man, ProfileGender.nonBinary],
      );
      expect(profile.relationshipMode, ProfileRelationshipMode.both);
      expect(profile.faithPreference, ProfileFaithPreference.withFaith);

      mode = 404;
      expect(await repo.getMyProfile(), isNull);

      mode = 500;
      await expectLater(repo.getMyProfile, throwsA(isA<ApiFailure>()));

      mode = 204;
      await expectLater(repo.getMyProfile, throwsA(isA<UnexpectedFailure>()));
    });

    test('upsertMyProfile normalizes payload and maps 403 CONSENT_REQUIRED', () async {
      Map<String, dynamic>? sentPayload;
      var failConsent = false;

      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/profile/me');
        expect(options.method, 'PUT');
        sentPayload = jsonDecode(options.data as String) as Map<String, dynamic>;
        if (failConsent) {
          return MockDioHttpClientAdapter.jsonResponse(
            <String, dynamic>{
              'statusCode': 403,
              'errorCode': 'CONSENT_REQUIRED',
              'message': 'Consentement requis',
            },
            statusCode: 403,
          );
        }
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'userId': '11111111-1111-4111-8111-111111111111',
          'displayName': 'Sarah',
          'bio': null,
          'city': 'Lyon',
          'countryCode': 'BE',
          'hasCoordinates': true,
          'searchRadiusKm': 75,
          'avatarUrl': null,
          'age': 28,
          'gender': 'WOMAN',
          'seekingGenders': <String>['MAN'],
          'relationshipMode': 'FRIENDSHIP',
          'faithPreference': 'WITHOUT_FAITH',
          'intentions': <String>['lasting_friendship'],
          'values': <String>['kindness'],
          'ageRangeMin': 22,
          'ageRangeMax': 38,
          'isDiscoverable': true,
          'updatedAt': '2026-11-28T11:00:00.000Z',
        });
      });

      final saved = await repo.upsertMyProfile(
        const UpsertProfileInput(
          displayName: '  Sarah  ',
          bio: '   ',
          city: ' Lyon ',
          countryCode: 'be',
          latitude: 50.85,
          longitude: 4.35,
          searchRadiusKm: 75,
          gender: ProfileGender.woman,
          seekingGenders: <ProfileGender>[
            ProfileGender.man,
            ProfileGender.unknown,
          ],
          relationshipMode: ProfileRelationshipMode.friendship,
          faithPreference: ProfileFaithPreference.withoutFaith,
          intentions: <String>['lasting_friendship'],
          values: <String>['kindness'],
          ageRangeMin: 22,
          ageRangeMax: 38,
          isDiscoverable: true,
        ),
      );

      expect(sentPayload?['displayName'], 'Sarah');
      expect(sentPayload?.containsKey('bio'), isFalse);
      expect(sentPayload?['city'], 'Lyon');
      expect(sentPayload?['countryCode'], 'BE');
      expect(sentPayload?['latitude'], 50.85);
      expect(sentPayload?['longitude'], 4.35);
      expect(sentPayload?['searchRadiusKm'], 75);
      expect(sentPayload?['seekingGenders'], <String>['MAN']);
      expect(saved.countryCode, 'BE');
      expect(saved.relationshipMode, ProfileRelationshipMode.friendship);

      failConsent = true;
      await expectLater(
        () => repo.upsertMyProfile(
          const UpsertProfileInput(
            displayName: 'Sarah',
            gender: ProfileGender.woman,
            relationshipMode: ProfileRelationshipMode.dating,
            faithPreference: ProfileFaithPreference.withFaith,
            intentions: <String>['marriage'],
            values: <String>['faith'],
          ),
        ),
        throwsA(
          isA<ApiFailure>().having(
            (ApiFailure f) => f.code,
            'code',
            ApiErrorCode.consentRequired,
          ),
        ),
      );
    });

    test('listConsents and recordConsent map all consent types and states', () async {
      Map<String, dynamic>? recordedPayload;
      final repo = createRepo((RequestOptions options, int _) async {
        expect(options.path, '/api/v1/profile/consents');
        if (options.method == 'GET') {
          return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
            'items': <Map<String, dynamic>>[
              <String, dynamic>{
                'consentType': 'TERMS_OF_SERVICE',
                'policyVersion': '2026-11',
                'granted': true,
                'grantedAt': '2026-11-28T09:00:00.000Z',
                'revokedAt': null,
              },
              <String, dynamic>{
                'consentType': 'PRIVACY_POLICY',
                'policyVersion': '2026-11',
                'granted': true,
                'grantedAt': '2026-11-28T09:00:00.000Z',
              },
              <String, dynamic>{
                'consentType': 'AGE_DECLARATION_18_PLUS',
                'policyVersion': '2026-11',
                'granted': true,
                'grantedAt': '2026-11-28T09:00:00.000Z',
              },
              <String, dynamic>{
                'consentType': 'SENSITIVE_DATA_FAITH_AND_VALUES',
                'policyVersion': '2026-11',
                'granted': false,
                'grantedAt': '2026-11-28T09:00:00.000Z',
                'revokedAt': '2026-11-28T10:00:00.000Z',
              },
              <String, dynamic>{
                'consentType': 'AI_SUMMARY_PROCESSING',
                'policyVersion': '2026-11',
                'granted': true,
                'grantedAt': '2026-11-28T09:00:00.000Z',
              },
            ],
          });
        }
        recordedPayload =
            jsonDecode(options.data as String) as Map<String, dynamic>;
        return MockDioHttpClientAdapter.jsonResponse(<String, dynamic>{
          'consentType': 'SENSITIVE_DATA_FAITH_AND_VALUES',
          'policyVersion': '2026-11',
          'granted': true,
          'grantedAt': '2026-11-28T11:30:00.000Z',
          'revokedAt': null,
        });
      });

      final consents = await repo.listConsents();
      expect(consents.length, 5);
      expect(
        consents[3].consentType,
        ProfileConsentType.sensitiveDataFaithAndValues,
      );
      expect(consents[3].isActive, isFalse);

      final updated = await repo.recordConsent(
        const RecordConsentInput(
          consentType: ProfileConsentType.sensitiveDataFaithAndValues,
          policyVersion: '2026-11',
          granted: true,
        ),
      );
      expect(
        recordedPayload?['consentType'],
        'SENSITIVE_DATA_FAITH_AND_VALUES',
      );
      expect(recordedPayload?['granted'], isTrue);
      expect(updated.isActive, isTrue);
    });

    test('ProfileMapper maps all enum variants including unknown fallbacks', () {
      expect(
        ProfileMapper.mapGender(Gender.PREFER_NOT_TO_SAY),
        ProfileGender.preferNotToSay,
      );
      expect(
        ProfileMapper.mapGender(Gender.unknownDefaultOpenApi),
        ProfileGender.unknown,
      );
      expect(
        ProfileMapper.toApiGender(ProfileGender.nonBinary),
        Gender.NON_BINARY,
      );
      expect(
        ProfileMapper.toApiGender(ProfileGender.unknown),
        Gender.PREFER_NOT_TO_SAY,
      );

      expect(
        ProfileMapper.mapRelationshipMode(RelationshipMode.DATING),
        ProfileRelationshipMode.dating,
      );
      expect(
        ProfileMapper.mapRelationshipMode(
          RelationshipMode.unknownDefaultOpenApi,
        ),
        ProfileRelationshipMode.unknown,
      );
      expect(
        ProfileMapper.toApiRelationshipMode(ProfileRelationshipMode.unknown),
        RelationshipMode.BOTH,
      );

      expect(
        ProfileMapper.mapFaithPreference(FaithPreference.unknownDefaultOpenApi),
        ProfileFaithPreference.unknown,
      );
      expect(
        ProfileMapper.toApiFaithPreference(ProfileFaithPreference.withFaith),
        FaithPreference.WITH_FAITH,
      );
      expect(
        ProfileMapper.toApiFaithPreference(ProfileFaithPreference.unknown),
        FaithPreference.WITHOUT_FAITH,
      );

      expect(
        ProfileMapper.mapConsentType(ConsentType.unknownDefaultOpenApi),
        ProfileConsentType.unknown,
      );
      expect(
        ProfileMapper.toApiConsentType(ProfileConsentType.termsOfService),
        ConsentType.TERMS_OF_SERVICE,
      );
      expect(
        ProfileMapper.toApiConsentType(ProfileConsentType.privacyPolicy),
        ConsentType.PRIVACY_POLICY,
      );
      expect(
        ProfileMapper.toApiConsentType(ProfileConsentType.ageDeclaration18Plus),
        ConsentType.AGE_DECLARATION_18_PLUS,
      );
      expect(
        ProfileMapper.toApiConsentType(ProfileConsentType.aiSummaryProcessing),
        ConsentType.AI_SUMMARY_PROCESSING,
      );
      expect(
        ProfileMapper.toApiConsentType(ProfileConsentType.unknown),
        ConsentType.unknownDefaultOpenApi,
      );
    });

    test('profileDataProviders construct datasource and repository cleanly', () {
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
        container.read(profileRemoteDataSourceProvider),
        isA<ProfileRemoteDataSource>(),
      );
      expect(
        container.read(profileRepositoryProvider),
        isA<ProfileRepositoryImpl>(),
      );
    });
  });
}
