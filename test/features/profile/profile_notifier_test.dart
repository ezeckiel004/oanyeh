import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/profile/data/profile_data_providers.dart';
import 'package:oanyeh/features/profile/domain/entities/profile_enums.dart';
import 'package:oanyeh/features/profile/domain/entities/reference_item.dart';
import 'package:oanyeh/features/profile/domain/entities/upsert_profile_input.dart';
import 'package:oanyeh/features/profile/domain/entities/user_consent.dart';
import 'package:oanyeh/features/profile/domain/entities/user_profile.dart';
import 'package:oanyeh/features/profile/domain/repositories/profile_repository.dart';
import 'package:oanyeh/features/profile/presentation/providers/profile_notifier.dart';

class FakeProfileRepository implements ProfileRepository {
  ProfileReferenceData referenceDataResult = const ProfileReferenceData(
    values: <ProfileReferenceItem>[
      ProfileReferenceItem(key: 'honesty', label: 'Honnêteté'),
      ProfileReferenceItem(key: 'kindness', label: 'Bienveillance'),
      ProfileReferenceItem(key: 'family', label: 'Famille'),
      ProfileReferenceItem(key: 'faith', label: 'Spiritualité'),
      ProfileReferenceItem(key: 'respect', label: 'Respect'),
      ProfileReferenceItem(key: 'curiosity', label: 'Curiosité'),
    ],
    intentions: <ProfileReferenceItem>[
      ProfileReferenceItem(
        key: 'serious_relationship',
        label: 'Relation sérieuse',
      ),
      ProfileReferenceItem(key: 'marriage', label: 'Fondation durable'),
      ProfileReferenceItem(
        key: 'lasting_friendship',
        label: 'Amitié sincère',
      ),
      ProfileReferenceItem(key: 'shared_values', label: 'Partage de valeurs'),
    ],
  );

  UserProfile? myProfileResult;
  UserProfile? upsertResult;
  List<UserConsent> consentsResult = <UserConsent>[
    UserConsent(
      consentType: ProfileConsentType.termsOfService,
      policyVersion: '2026-11',
      granted: true,
      grantedAt: DateTime.utc(2026, 11, 28, 9),
    ),
    UserConsent(
      consentType: ProfileConsentType.privacyPolicy,
      policyVersion: '2026-11',
      granted: true,
      grantedAt: DateTime.utc(2026, 11, 28, 9),
    ),
    UserConsent(
      consentType: ProfileConsentType.ageDeclaration18Plus,
      policyVersion: '2026-11',
      granted: true,
      grantedAt: DateTime.utc(2026, 11, 28, 9),
    ),
  ];

  AppFailure? nextError;
  AppFailure? nextConsentError;
  AppFailure? nextUpsertError;

  int getReferenceDataCalls = 0;
  int getMyProfileCalls = 0;
  int upsertMyProfileCalls = 0;
  int uploadAvatarCalls = 0;
  int deleteAvatarCalls = 0;
  int listConsentsCalls = 0;
  int recordConsentCalls = 0;
  String uploadedAvatarUrlResult = '/api/v1/profile/avatar/11111111-1111-4111-8111-111111111111?v=1';

  UpsertProfileInput? lastUpsertInput;
  RecordConsentInput? lastConsentInput;

  @override
  Future<ProfileReferenceData> getReferenceData() async {
    getReferenceDataCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    return referenceDataResult;
  }

  @override
  Future<UserProfile?> getMyProfile() async {
    getMyProfileCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    return myProfileResult;
  }

  @override
  Future<UserProfile> upsertMyProfile(UpsertProfileInput input) async {
    upsertMyProfileCalls++;
    lastUpsertInput = input;
    if (nextUpsertError != null) {
      throw nextUpsertError!;
    }
    if (nextError != null) {
      throw nextError!;
    }
    final result = upsertResult ??
        UserProfile(
          userId: '11111111-1111-4111-8111-111111111111',
          displayName: input.displayName,
          bio: input.bio,
          city: input.city,
          countryCode: input.countryCode,
          hasCoordinates: input.latitude != null && input.longitude != null,
          searchRadiusKm: input.searchRadiusKm,
          avatarUrl: input.avatarUrl,
          age: 29,
          gender: input.gender,
          seekingGenders: input.seekingGenders,
          relationshipMode: input.relationshipMode,
          faithPreference: input.faithPreference,
          intentions: input.intentions,
          values: input.values,
          ageRangeMin: input.ageRangeMin,
          ageRangeMax: input.ageRangeMax,
          isDiscoverable: input.isDiscoverable,
          updatedAt: DateTime.utc(2026, 11, 28, 12),
        );
    myProfileResult = result;
    return result;
  }

  @override
  Future<String> uploadAvatar(Uint8List bytes, String filename) async {
    uploadAvatarCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    myProfileResult = myProfileResult?.copyWith(avatarUrl: uploadedAvatarUrlResult);
    return uploadedAvatarUrlResult;
  }

  @override
  Future<void> deleteAvatar() async {
    deleteAvatarCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    myProfileResult = myProfileResult?.copyWith(clearAvatarUrl: true);
  }

  @override
  Future<List<UserConsent>> listConsents() async {
    listConsentsCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    return consentsResult;
  }

  @override
  Future<UserConsent> recordConsent(RecordConsentInput input) async {
    recordConsentCalls++;
    lastConsentInput = input;
    if (nextConsentError != null) {
      throw nextConsentError!;
    }
    if (nextError != null) {
      throw nextError!;
    }
    final now = DateTime.utc(2026, 11, 28, 12);
    final updated = UserConsent(
      consentType: input.consentType,
      policyVersion: input.policyVersion,
      granted: input.granted,
      grantedAt: now,
      revokedAt: input.granted ? null : now,
    );
    consentsResult = <UserConsent>[
      for (final item in consentsResult)
        if (item.consentType != input.consentType) item,
      updated,
    ];
    return updated;
  }
}

void main() {
  final sampleProfile = UserProfile(
    userId: '11111111-1111-4111-8111-111111111111',
    displayName: 'Sarah',
    bio: 'Bonjour',
    city: 'Lyon',
    countryCode: 'FR',
    hasCoordinates: false,
    searchRadiusKm: null,
    age: 29,
    gender: ProfileGender.woman,
    seekingGenders: const <ProfileGender>[ProfileGender.man],
    relationshipMode: ProfileRelationshipMode.dating,
    faithPreference: ProfileFaithPreference.withFaith,
    intentions: const <String>['serious_relationship'],
    values: const <String>['honesty', 'kindness'],
    ageRangeMin: 25,
    ageRangeMax: 35,
    isDiscoverable: true,
    updatedAt: DateTime.utc(2026, 11, 28, 10),
  );

  const sampleInput = UpsertProfileInput(
    displayName: 'Sarah',
    bio: 'Bonjour',
    city: 'Lyon',
    countryCode: 'FR',
    gender: ProfileGender.woman,
    seekingGenders: <ProfileGender>[ProfileGender.man],
    relationshipMode: ProfileRelationshipMode.dating,
    faithPreference: ProfileFaithPreference.withFaith,
    intentions: <String>['serious_relationship'],
    values: <String>['honesty', 'kindness'],
    ageRangeMin: 25,
    ageRangeMax: 35,
  );

  group('ProfileNotifier', () {
    late FakeProfileRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeProfileRepository();
      container = ProviderContainer(
        overrides: <Override>[
          profileRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('loadInitial loads catalog, existing profile, and consents', () async {
      fakeRepo.myProfileResult = sampleProfile;
      fakeRepo.consentsResult = <UserConsent>[
        ...fakeRepo.consentsResult,
        UserConsent(
          consentType: ProfileConsentType.sensitiveDataFaithAndValues,
          policyVersion: '2026-11',
          granted: true,
          grantedAt: DateTime.utc(2026, 11, 28, 9),
        ),
      ];

      final notifier = container.read(profileNotifierProvider.notifier);
      await notifier.loadInitial();

      final state = container.read(profileNotifierProvider);
      expect(state.status, ProfileLoadStatus.ready);
      expect(state.hasProfile, isTrue);
      expect(state.profile, sampleProfile);
      expect(state.referenceData?.values.length, 6);
      expect(state.hasFaithConsent, isTrue);
      expect(state.hasAiSummaryConsent, isFalse);
      expect(
        state.consentFor(ProfileConsentType.termsOfService)?.isActive,
        isTrue,
      );
      expect(state.consentFor(ProfileConsentType.aiSummaryProcessing), isNull);
    });

    test('loadInitial handles null profile (setup flow) and failure state', () async {
      final notifier = container.read(profileNotifierProvider.notifier);

      await notifier.loadInitial();
      var state = container.read(profileNotifierProvider);
      expect(state.status, ProfileLoadStatus.ready);
      expect(state.hasProfile, isFalse);
      expect(state.profile, isNull);

      fakeRepo.nextError = const AppFailure.network(detail: 'offline');
      await notifier.loadInitial();
      state = container.read(profileNotifierProvider);
      expect(state.status, ProfileLoadStatus.error);
      expect(state.failure, const AppFailure.network(detail: 'offline'));
    });

    test('saveProfile updates profile on success and exposes failure on error', () async {
      final notifier = container.read(profileNotifierProvider.notifier);
      await notifier.loadInitial();

      final ok = await notifier.saveProfile(sampleInput);
      expect(ok, isTrue);
      var state = container.read(profileNotifierProvider);
      expect(state.profile?.displayName, 'Sarah');
      expect(state.profileSavedSuccess, isTrue);
      expect(state.isSavingProfile, isFalse);

      notifier.clearFeedback();
      expect(container.read(profileNotifierProvider).profileSavedSuccess, isFalse);

      fakeRepo.nextUpsertError = const AppFailure.api(
        code: ApiErrorCode.consentRequired,
        rawCode: 'CONSENT_REQUIRED',
        statusCode: 403,
      );
      final failed = await notifier.saveProfile(sampleInput);
      expect(failed, isFalse);
      state = container.read(profileNotifierProvider);
      expect(state.isSavingProfile, isFalse);
      expect(
        state.failure,
        isA<ApiFailure>().having(
          (ApiFailure f) => f.code,
          'code',
          ApiErrorCode.consentRequired,
        ),
      );
    });

    test('recordConsent grants faith consent and revoking reverts profile to WITHOUT_FAITH (R3)', () async {
      fakeRepo.myProfileResult = sampleProfile;
      final notifier = container.read(profileNotifierProvider.notifier);
      await notifier.loadInitial();

      final grantedOk = await notifier.recordConsent(
        consentType: ProfileConsentType.sensitiveDataFaithAndValues,
        granted: true,
      );
      expect(grantedOk, isTrue);
      var state = container.read(profileNotifierProvider);
      expect(state.hasFaithConsent, isTrue);
      expect(state.consentFeedback, ProfileConsentFeedback.faithGranted);
      expect(state.profile?.faithPreference, ProfileFaithPreference.withFaith);

      final revokedOk = await notifier.recordConsent(
        consentType: ProfileConsentType.sensitiveDataFaithAndValues,
        granted: false,
      );
      expect(revokedOk, isTrue);
      state = container.read(profileNotifierProvider);
      expect(state.hasFaithConsent, isFalse);
      expect(state.consentFeedback, ProfileConsentFeedback.faithRevoked);
      expect(
        state.profile?.faithPreference,
        ProfileFaithPreference.withoutFaith,
      );
      expect(state.profile?.isDiscoverable, isTrue);

      final aiOk = await notifier.recordConsent(
        consentType: ProfileConsentType.aiSummaryProcessing,
        granted: true,
      );
      expect(aiOk, isTrue);
      expect(
        container.read(profileNotifierProvider).consentFeedback,
        ProfileConsentFeedback.updated,
      );
      expect(
        container.read(profileNotifierProvider).hasAiSummaryConsent,
        isTrue,
      );
    });

    test('refreshConsents and grantFaithConsentAndSaveProfile handle success and errors', () async {
      final notifier = container.read(profileNotifierProvider.notifier);

      await notifier.refreshConsents();
      expect(container.read(profileNotifierProvider).consents.length, 3);
      expect(
        container.read(profileNotifierProvider).status,
        ProfileLoadStatus.initial,
      );
      expect(
        container.read(profileNotifierProvider).profileLoadedVersion,
        0,
      );

      fakeRepo.nextError = const AppFailure.timeout();
      await notifier.refreshConsents();
      expect(
        container.read(profileNotifierProvider).failure,
        const AppFailure.timeout(),
      );

      fakeRepo.nextError = null;
      await notifier.loadInitial();
      expect(
        container.read(profileNotifierProvider).status,
        ProfileLoadStatus.ready,
      );
      expect(
        container.read(profileNotifierProvider).profileLoadedVersion,
        1,
      );
      await notifier.refreshConsents();
      expect(
        container.read(profileNotifierProvider).status,
        ProfileLoadStatus.ready,
      );
      fakeRepo.nextConsentError = const AppFailure.api(
        code: ApiErrorCode.validationError,
        rawCode: 'VALIDATION_ERROR',
        statusCode: 400,
      );
      final failedShortCircuit = await notifier.grantFaithConsentAndSaveProfile(
        input: sampleInput,
      );
      expect(failedShortCircuit, isFalse);
      expect(fakeRepo.upsertMyProfileCalls, 0);

      fakeRepo.nextConsentError = null;
      final savedOk = await notifier.grantFaithConsentAndSaveProfile(
        input: sampleInput,
      );
      expect(savedOk, isTrue);
      expect(fakeRepo.recordConsentCalls, 2);
      expect(fakeRepo.upsertMyProfileCalls, 1);
      expect(container.read(profileNotifierProvider).hasFaithConsent, isTrue);
      expect(
        container.read(profileNotifierProvider).profileSavedSuccess,
        isTrue,
      );
    });

    test('uploadAvatar & deleteAvatar update profile avatarUrl state cleanly', () async {
      fakeRepo.myProfileResult = UserProfile(
        userId: '11111111-1111-4111-8111-111111111111',
        displayName: 'Sarah',
        countryCode: 'FR',
        hasCoordinates: false,
        age: 29,
        gender: ProfileGender.woman,
        seekingGenders: const <ProfileGender>[ProfileGender.man],
        relationshipMode: ProfileRelationshipMode.dating,
        faithPreference: ProfileFaithPreference.withoutFaith,
        intentions: const <String>['serious_relationship'],
        values: const <String>['honesty'],
        ageRangeMin: 24,
        ageRangeMax: 36,
        isDiscoverable: true,
        updatedAt: DateTime.utc(2026, 11, 28, 12),
      );
      final container = ProviderContainer(
        overrides: <Override>[
          profileRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(profileNotifierProvider.notifier);
      await notifier.loadInitial();

      final ok = await notifier.uploadAvatar(Uint8List.fromList(<int>[1, 2, 3]), 'photo.jpg');
      expect(ok, isTrue);
      expect(
        container.read(profileNotifierProvider).profile?.avatarUrl,
        fakeRepo.uploadedAvatarUrlResult,
      );
      expect(container.read(profileNotifierProvider).avatarSavedSuccess, isTrue);

      final deleted = await notifier.deleteAvatar();
      expect(deleted, isTrue);
      expect(container.read(profileNotifierProvider).profile?.avatarUrl, isNull);
    });
  });
}
