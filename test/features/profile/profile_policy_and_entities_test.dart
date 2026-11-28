import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/features/profile/domain/entities/profile_enums.dart';
import 'package:oanyeh/features/profile/domain/entities/profile_policy.dart';
import 'package:oanyeh/features/profile/domain/entities/reference_item.dart';
import 'package:oanyeh/features/profile/domain/entities/upsert_profile_input.dart';
import 'package:oanyeh/features/profile/domain/entities/user_consent.dart';
import 'package:oanyeh/features/profile/domain/entities/user_profile.dart';

void main() {
  group('ProfilePolicy validation', () {
    test('validates displayName bounds (2..40)', () {
      expect(
        ProfilePolicy.validateDisplayName('   '),
        ProfileValidationIssue.displayNameRequired,
      );
      expect(
        ProfilePolicy.validateDisplayName('A'),
        ProfileValidationIssue.displayNameTooShort,
      );
      expect(ProfilePolicy.validateDisplayName('Li'), isNull);
      expect(ProfilePolicy.validateDisplayName('A' * 40), isNull);
      expect(
        ProfilePolicy.validateDisplayName('A' * 41),
        ProfileValidationIssue.displayNameTooLong,
      );
    });

    test('validates bio, city, and ISO alpha-2 countryCode', () {
      expect(ProfilePolicy.validateBio(null), isNull);
      expect(ProfilePolicy.validateBio('B' * 500), isNull);
      expect(
        ProfilePolicy.validateBio('B' * 501),
        ProfileValidationIssue.bioTooLong,
      );

      expect(ProfilePolicy.validateCity(null), isNull);
      expect(ProfilePolicy.validateCity('C' * 80), isNull);
      expect(
        ProfilePolicy.validateCity('C' * 81),
        ProfileValidationIssue.cityTooLong,
      );

      expect(ProfilePolicy.validateCountryCode('fr'), isNull);
      expect(ProfilePolicy.validateCountryCode('BE'), isNull);
      expect(
        ProfilePolicy.validateCountryCode('FRA'),
        ProfileValidationIssue.countryCodeInvalid,
      );
      expect(
        ProfilePolicy.validateCountryCode('12'),
        ProfileValidationIssue.countryCodeInvalid,
      );
    });

    test('validates optional coordinates pairing, bounds, and searchRadiusKm (D7)', () {
      expect(
        ProfilePolicy.validateCoordinates(latitude: null, longitude: null),
        isNull,
      );
      expect(
        ProfilePolicy.validateCoordinates(latitude: 45.76, longitude: null),
        ProfileValidationIssue.coordinatesMustBePaired,
      );
      expect(
        ProfilePolicy.validateCoordinates(latitude: null, longitude: 4.83),
        ProfileValidationIssue.coordinatesMustBePaired,
      );
      expect(
        ProfilePolicy.validateCoordinates(latitude: 91, longitude: 4.83),
        ProfileValidationIssue.latitudeOutOfRange,
      );
      expect(
        ProfilePolicy.validateCoordinates(latitude: -90.1, longitude: 4.83),
        ProfileValidationIssue.latitudeOutOfRange,
      );
      expect(
        ProfilePolicy.validateCoordinates(latitude: 45.76, longitude: 181),
        ProfileValidationIssue.longitudeOutOfRange,
      );
      expect(
        ProfilePolicy.validateCoordinates(latitude: 45.76, longitude: -180.5),
        ProfileValidationIssue.longitudeOutOfRange,
      );
      expect(
        ProfilePolicy.validateCoordinates(latitude: 45.76, longitude: 4.83),
        isNull,
      );

      expect(ProfilePolicy.validateSearchRadiusKm(null), isNull);
      expect(ProfilePolicy.validateSearchRadiusKm(5), isNull);
      expect(ProfilePolicy.validateSearchRadiusKm(500), isNull);
      expect(
        ProfilePolicy.validateSearchRadiusKm(4),
        ProfileValidationIssue.searchRadiusOutOfRange,
      );
      expect(
        ProfilePolicy.validateSearchRadiusKm(501),
        ProfileValidationIssue.searchRadiusOutOfRange,
      );
    });

    test('validates intentions (1..3), values (1..5), age range (18..99), and full input', () {
      expect(
        ProfilePolicy.validateIntentions(<String>[]),
        ProfileValidationIssue.intentionsCountOutOfRange,
      );
      expect(ProfilePolicy.validateIntentions(<String>['marriage']), isNull);
      expect(
        ProfilePolicy.validateIntentions(<String>['a', 'b', 'c']),
        isNull,
      );
      expect(
        ProfilePolicy.validateIntentions(<String>['a', 'b', 'c', 'd']),
        ProfileValidationIssue.intentionsCountOutOfRange,
      );

      expect(
        ProfilePolicy.validateValues(<String>[]),
        ProfileValidationIssue.valuesCountOutOfRange,
      );
      expect(
        ProfilePolicy.validateValues(<String>['a', 'b', 'c', 'd', 'e']),
        isNull,
      );
      expect(
        ProfilePolicy.validateValues(<String>['a', 'b', 'c', 'd', 'e', 'f']),
        ProfileValidationIssue.valuesCountOutOfRange,
      );

      expect(ProfilePolicy.validateAgeRange(18, 99), isNull);
      expect(
        ProfilePolicy.validateAgeRange(17, 30),
        ProfileValidationIssue.ageRangeInvalid,
      );
      expect(
        ProfilePolicy.validateAgeRange(18, 100),
        ProfileValidationIssue.ageRangeInvalid,
      );
      expect(
        ProfilePolicy.validateAgeRange(35, 30),
        ProfileValidationIssue.ageRangeInvalid,
      );

      const validInput = UpsertProfileInput(
        displayName: 'Sarah',
        bio: 'Bonjour',
        city: 'Lyon',
        countryCode: 'FR',
        latitude: 45.764,
        longitude: 4.8357,
        searchRadiusKm: 30,
        gender: ProfileGender.woman,
        seekingGenders: <ProfileGender>[ProfileGender.man],
        relationshipMode: ProfileRelationshipMode.dating,
        faithPreference: ProfileFaithPreference.withoutFaith,
        intentions: <String>['serious_relationship'],
        values: <String>['honesty', 'kindness'],
        ageRangeMin: 24,
        ageRangeMax: 36,
      );
      expect(ProfilePolicy.validateUpsertInput(validInput), isEmpty);

      final invalidInput = validInput.copyWith(
        displayName: '',
        intentions: <String>[],
        values: <String>[],
        ageRangeMin: 16,
      );
      expect(
        ProfilePolicy.validateUpsertInput(invalidInput),
        containsAll(<ProfileValidationIssue>[
          ProfileValidationIssue.displayNameRequired,
          ProfileValidationIssue.intentionsCountOutOfRange,
          ProfileValidationIssue.valuesCountOutOfRange,
          ProfileValidationIssue.ageRangeInvalid,
        ]),
      );
    });
  });

  group('ProfilePolicy RGPD & R3 faith consent rules', () {
    final now = DateTime.utc(2026, 11, 28, 10);

    UserConsent consent(
      ProfileConsentType type, {
      bool granted = true,
      DateTime? revokedAt,
    }) {
      return UserConsent(
        consentType: type,
        policyVersion: '2026-11',
        granted: granted,
        grantedAt: now,
        revokedAt: revokedAt,
      );
    }

    test('checks mandatory and faith consents accurately', () {
      final mandatoryOnly = <UserConsent>[
        consent(ProfileConsentType.termsOfService),
        consent(ProfileConsentType.privacyPolicy),
        consent(ProfileConsentType.ageDeclaration18Plus),
      ];
      expect(ProfilePolicy.hasMandatoryConsents(mandatoryOnly), isTrue);
      expect(
        ProfilePolicy.requiresFaithConsentModal(
          desiredFaith: ProfileFaithPreference.withFaith,
          consents: mandatoryOnly,
        ),
        isTrue,
      );
      expect(
        ProfilePolicy.requiresFaithConsentModal(
          desiredFaith: ProfileFaithPreference.withoutFaith,
          consents: mandatoryOnly,
        ),
        isFalse,
      );

      final withRevokedFaith = <UserConsent>[
        ...mandatoryOnly,
        consent(
          ProfileConsentType.sensitiveDataFaithAndValues,
          granted: false,
          revokedAt: now,
        ),
      ];
      expect(
        ProfilePolicy.requiresFaithConsentModal(
          desiredFaith: ProfileFaithPreference.withFaith,
          consents: withRevokedFaith,
        ),
        isTrue,
      );

      final withGrantedFaith = <UserConsent>[
        ...mandatoryOnly,
        consent(ProfileConsentType.sensitiveDataFaithAndValues),
      ];
      expect(
        ProfilePolicy.requiresFaithConsentModal(
          desiredFaith: ProfileFaithPreference.withFaith,
          consents: withGrantedFaith,
        ),
        isFalse,
      );
    });

    test('reverts WITH_FAITH to WITHOUT_FAITH when faith consent is revoked (R3)', () {
      expect(
        ProfilePolicy.faithPreferenceAfterConsentChange(
          currentFaith: ProfileFaithPreference.withFaith,
          consentType: ProfileConsentType.sensitiveDataFaithAndValues,
          granted: false,
        ),
        ProfileFaithPreference.withoutFaith,
      );
      expect(
        ProfilePolicy.faithPreferenceAfterConsentChange(
          currentFaith: ProfileFaithPreference.withFaith,
          consentType: ProfileConsentType.aiSummaryProcessing,
          granted: false,
        ),
        ProfileFaithPreference.withFaith,
      );
      expect(
        ProfilePolicy.faithPreferenceAfterConsentChange(
          currentFaith: ProfileFaithPreference.withoutFaith,
          consentType: ProfileConsentType.sensitiveDataFaithAndValues,
          granted: true,
        ),
        ProfileFaithPreference.withoutFaith,
      );
    });
  });

  group('Domain entity equality and copyWith', () {
    test('supports copyWith, ==, and hashCode across profile entities', () {
      const refItemA = ProfileReferenceItem(key: 'honesty', label: 'Honnêteté');
      const refItemB = ProfileReferenceItem(key: 'honesty', label: 'Honnêteté');
      expect(refItemA, refItemB);
      expect(refItemA.hashCode, refItemB.hashCode);

      const refDataA = ProfileReferenceData(
        values: <ProfileReferenceItem>[refItemA],
        intentions: <ProfileReferenceItem>[
          ProfileReferenceItem(key: 'marriage', label: 'Mariage'),
        ],
      );
      expect(
        refDataA,
        const ProfileReferenceData(
          values: <ProfileReferenceItem>[refItemB],
          intentions: <ProfileReferenceItem>[
            ProfileReferenceItem(key: 'marriage', label: 'Mariage'),
          ],
        ),
      );
      expect(refDataA.hashCode, refDataA.hashCode);

      final now = DateTime.utc(2026, 11, 28, 12);
      final profile = UserProfile(
        userId: 'user-1',
        displayName: 'Sarah',
        bio: 'Bio',
        city: 'Lyon',
        countryCode: 'FR',
        hasCoordinates: true,
        searchRadiusKm: 50,
        avatarUrl: 'https://exemple.fr/a.png',
        age: 29,
        gender: ProfileGender.woman,
        seekingGenders: const <ProfileGender>[ProfileGender.man],
        relationshipMode: ProfileRelationshipMode.dating,
        faithPreference: ProfileFaithPreference.withFaith,
        intentions: const <String>['marriage'],
        values: const <String>['honesty'],
        ageRangeMin: 25,
        ageRangeMax: 35,
        isDiscoverable: true,
        updatedAt: now,
      );
      expect(profile, profile.copyWith());
      expect(profile.hashCode, profile.copyWith().hashCode);

      final clearedProfile = profile.copyWith(
        clearBio: true,
        clearCity: true,
        clearSearchRadiusKm: true,
        clearAvatarUrl: true,
        faithPreference: ProfileFaithPreference.withoutFaith,
      );
      expect(clearedProfile.bio, isNull);
      expect(clearedProfile.city, isNull);
      expect(clearedProfile.searchRadiusKm, isNull);
      expect(clearedProfile.avatarUrl, isNull);
      expect(clearedProfile == profile, isFalse);

      const input = UpsertProfileInput(
        displayName: 'Sarah',
        bio: 'Bio',
        city: 'Lyon',
        latitude: 45.7,
        longitude: 4.8,
        searchRadiusKm: 40,
        avatarUrl: 'url',
        gender: ProfileGender.woman,
        relationshipMode: ProfileRelationshipMode.both,
        faithPreference: ProfileFaithPreference.withoutFaith,
        intentions: <String>['marriage'],
        values: <String>['honesty'],
      );
      expect(input, input.copyWith());
      expect(input.hashCode, input.copyWith().hashCode);
      final clearedInput = input.copyWith(
        clearBio: true,
        clearCity: true,
        clearLatitude: true,
        clearLongitude: true,
        clearSearchRadiusKm: true,
        clearAvatarUrl: true,
      );
      expect(clearedInput.latitude, isNull);
      expect(clearedInput == input, isFalse);

      final consent = UserConsent(
        consentType: ProfileConsentType.sensitiveDataFaithAndValues,
        policyVersion: '2026-11',
        granted: true,
        grantedAt: now,
        revokedAt: now,
      );
      expect(consent, consent.copyWith());
      expect(consent.isActive, isFalse);
      expect(consent.hashCode, consent.copyWith().hashCode);
      final activeConsent = consent.copyWith(clearRevokedAt: true);
      expect(activeConsent.isActive, isTrue);

      const recordInputA = RecordConsentInput(
        consentType: ProfileConsentType.aiSummaryProcessing,
        policyVersion: '2026-11',
        granted: true,
      );
      const recordInputB = RecordConsentInput(
        consentType: ProfileConsentType.aiSummaryProcessing,
        policyVersion: '2026-11',
        granted: true,
      );
      expect(recordInputA, recordInputB);
      expect(recordInputA.hashCode, recordInputB.hashCode);
    });
  });
}
