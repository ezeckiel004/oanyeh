import 'package:oanyeh_api/oanyeh_api.dart';

import '../../domain/entities/profile_enums.dart';
import '../../domain/entities/reference_item.dart';
import '../../domain/entities/upsert_profile_input.dart';
import '../../domain/entities/user_consent.dart';
import '../../domain/entities/user_profile.dart';

/// Maps OpenAPI profile & consent DTOs (`oanyeh_api`) to pure domain entities.
abstract final class ProfileMapper {
  static ProfileGender mapGender(Gender gender) {
    return switch (gender) {
      Gender.WOMAN => ProfileGender.woman,
      Gender.MAN => ProfileGender.man,
      Gender.NON_BINARY => ProfileGender.nonBinary,
      Gender.PREFER_NOT_TO_SAY => ProfileGender.preferNotToSay,
      Gender.unknownDefaultOpenApi => ProfileGender.unknown,
    };
  }

  static Gender toApiGender(ProfileGender gender) {
    return switch (gender) {
      ProfileGender.woman => Gender.WOMAN,
      ProfileGender.man => Gender.MAN,
      ProfileGender.nonBinary => Gender.NON_BINARY,
      ProfileGender.preferNotToSay ||
      ProfileGender.unknown =>
        Gender.PREFER_NOT_TO_SAY,
    };
  }

  static ProfileRelationshipMode mapRelationshipMode(RelationshipMode mode) {
    return switch (mode) {
      RelationshipMode.DATING => ProfileRelationshipMode.dating,
      RelationshipMode.FRIENDSHIP => ProfileRelationshipMode.friendship,
      RelationshipMode.BOTH => ProfileRelationshipMode.both,
      RelationshipMode.unknownDefaultOpenApi => ProfileRelationshipMode.unknown,
    };
  }

  static RelationshipMode toApiRelationshipMode(ProfileRelationshipMode mode) {
    return switch (mode) {
      ProfileRelationshipMode.dating => RelationshipMode.DATING,
      ProfileRelationshipMode.friendship => RelationshipMode.FRIENDSHIP,
      ProfileRelationshipMode.both ||
      ProfileRelationshipMode.unknown =>
        RelationshipMode.BOTH,
    };
  }

  static ProfileFaithPreference mapFaithPreference(FaithPreference faith) {
    return switch (faith) {
      FaithPreference.WITH_FAITH => ProfileFaithPreference.withFaith,
      FaithPreference.WITHOUT_FAITH => ProfileFaithPreference.withoutFaith,
      FaithPreference.unknownDefaultOpenApi => ProfileFaithPreference.unknown,
    };
  }

  static FaithPreference toApiFaithPreference(ProfileFaithPreference faith) {
    return switch (faith) {
      ProfileFaithPreference.withFaith => FaithPreference.WITH_FAITH,
      ProfileFaithPreference.withoutFaith ||
      ProfileFaithPreference.unknown =>
        FaithPreference.WITHOUT_FAITH,
    };
  }

  static ProfileConsentType mapConsentType(ConsentType type) {
    return switch (type) {
      ConsentType.TERMS_OF_SERVICE => ProfileConsentType.termsOfService,
      ConsentType.PRIVACY_POLICY => ProfileConsentType.privacyPolicy,
      ConsentType.AGE_DECLARATION_18_PLUS =>
        ProfileConsentType.ageDeclaration18Plus,
      ConsentType.SENSITIVE_DATA_FAITH_AND_VALUES =>
        ProfileConsentType.sensitiveDataFaithAndValues,
      ConsentType.AI_SUMMARY_PROCESSING =>
        ProfileConsentType.aiSummaryProcessing,
      ConsentType.unknownDefaultOpenApi => ProfileConsentType.unknown,
    };
  }

  static ConsentType toApiConsentType(ProfileConsentType type) {
    return switch (type) {
      ProfileConsentType.termsOfService => ConsentType.TERMS_OF_SERVICE,
      ProfileConsentType.privacyPolicy => ConsentType.PRIVACY_POLICY,
      ProfileConsentType.ageDeclaration18Plus =>
        ConsentType.AGE_DECLARATION_18_PLUS,
      ProfileConsentType.sensitiveDataFaithAndValues =>
        ConsentType.SENSITIVE_DATA_FAITH_AND_VALUES,
      ProfileConsentType.aiSummaryProcessing =>
        ConsentType.AI_SUMMARY_PROCESSING,
      ProfileConsentType.unknown => ConsentType.unknownDefaultOpenApi,
    };
  }

  static ProfileReferenceItem toReferenceItem(ReferenceItem dto) {
    return ProfileReferenceItem(key: dto.key, label: dto.label);
  }

  static ProfileReferenceData toReferenceData(
    ProfileReferenceDataResponse dto,
  ) {
    return ProfileReferenceData(
      values: dto.values.map(toReferenceItem).toList(growable: false),
      intentions: dto.intentions.map(toReferenceItem).toList(growable: false),
    );
  }

  static UserProfile toUserProfile(MyProfileResponse dto) {
    return UserProfile(
      userId: dto.userId,
      displayName: dto.displayName,
      bio: dto.bio,
      city: dto.city,
      countryCode: dto.countryCode,
      hasCoordinates: dto.hasCoordinates,
      searchRadiusKm: dto.searchRadiusKm,
      avatarUrl: dto.avatarUrl,
      age: dto.age,
      gender: mapGender(dto.gender),
      seekingGenders: dto.seekingGenders.map(mapGender).toList(growable: false),
      relationshipMode: mapRelationshipMode(dto.relationshipMode),
      faithPreference: mapFaithPreference(dto.faithPreference),
      intentions: List<String>.unmodifiable(dto.intentions),
      values: List<String>.unmodifiable(dto.values),
      ageRangeMin: dto.ageRangeMin,
      ageRangeMax: dto.ageRangeMax,
      isDiscoverable: dto.isDiscoverable,
      updatedAt: dto.updatedAt,
    );
  }

  static UpsertProfileRequest toUpsertProfileRequest(UpsertProfileInput input) {
    return UpsertProfileRequest(
      displayName: input.displayName.trim(),
      bio: _normalizeOptionalText(input.bio),
      city: _normalizeOptionalText(input.city),
      countryCode: input.countryCode.trim().toUpperCase(),
      latitude: input.latitude,
      longitude: input.longitude,
      searchRadiusKm: input.searchRadiusKm,
      avatarUrl: _normalizeOptionalText(input.avatarUrl),
      gender: toApiGender(input.gender),
      seekingGenders: input.seekingGenders
          .where((ProfileGender g) => g != ProfileGender.unknown)
          .map(toApiGender)
          .toList(growable: false),
      relationshipMode: toApiRelationshipMode(input.relationshipMode),
      faithPreference: toApiFaithPreference(input.faithPreference),
      intentions: List<String>.from(input.intentions),
      values: List<String>.from(input.values),
      ageRangeMin: input.ageRangeMin,
      ageRangeMax: input.ageRangeMax,
      isDiscoverable: input.isDiscoverable,
    );
  }

  static UserConsent toUserConsent(UserConsentView dto) {
    return UserConsent(
      consentType: mapConsentType(dto.consentType),
      policyVersion: dto.policyVersion,
      granted: dto.granted,
      grantedAt: dto.grantedAt,
      revokedAt: dto.revokedAt,
    );
  }

  static RecordConsentRequest toRecordConsentRequest(RecordConsentInput input) {
    return RecordConsentRequest(
      consentType: toApiConsentType(input.consentType),
      policyVersion: input.policyVersion.trim(),
      granted: input.granted,
    );
  }

  static String? _normalizeOptionalText(String? value) {
    if (value == null) {
      return null;
    }
    final trimmed = value.trim();
    return trimmed.isEmpty ? null : trimmed;
  }
}
