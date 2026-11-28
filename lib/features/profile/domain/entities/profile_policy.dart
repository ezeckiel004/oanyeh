import 'profile_enums.dart';
import 'upsert_profile_input.dart';
import 'user_consent.dart';

/// Validation result codes for profile form fields and business invariants.
enum ProfileValidationIssue {
  displayNameRequired,
  displayNameTooShort,
  displayNameTooLong,
  bioTooLong,
  cityTooLong,
  countryCodeInvalid,
  coordinatesMustBePaired,
  latitudeOutOfRange,
  longitudeOutOfRange,
  searchRadiusOutOfRange,
  intentionsCountOutOfRange,
  valuesCountOutOfRange,
  ageRangeInvalid,
}

/// Pure domain rules and validators for profiles and RGPD consents (R3, R4, D7).
abstract final class ProfilePolicy {
  static const int minDisplayNameLength = 2;
  static const int maxDisplayNameLength = 40;
  static const int maxBioLength = 500;
  static const int maxCityLength = 80;
  static const int minIntentionsCount = 1;
  static const int maxIntentionsCount = 3;
  static const int minValuesCount = 1;
  static const int maxValuesCount = 5;
  static const int minAge = 18;
  static const int maxAge = 99;
  static const int minSearchRadiusKm = 5;
  static const int maxSearchRadiusKm = 500;
  static const String defaultCountryCode = 'FR';
  static const String currentPolicyVersion = '2026-11';

  static final RegExp _countryCodeRegex = RegExp(r'^[A-Z]{2}$');

  static ProfileValidationIssue? validateDisplayName(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return ProfileValidationIssue.displayNameRequired;
    }
    if (trimmed.length < minDisplayNameLength) {
      return ProfileValidationIssue.displayNameTooShort;
    }
    if (trimmed.length > maxDisplayNameLength) {
      return ProfileValidationIssue.displayNameTooLong;
    }
    return null;
  }

  static ProfileValidationIssue? validateBio(String? raw) {
    if (raw == null) {
      return null;
    }
    if (raw.trim().length > maxBioLength) {
      return ProfileValidationIssue.bioTooLong;
    }
    return null;
  }

  static ProfileValidationIssue? validateCity(String? raw) {
    if (raw == null) {
      return null;
    }
    if (raw.trim().length > maxCityLength) {
      return ProfileValidationIssue.cityTooLong;
    }
    return null;
  }

  static ProfileValidationIssue? validateCountryCode(String raw) {
    final normalized = raw.trim().toUpperCase();
    if (!_countryCodeRegex.hasMatch(normalized)) {
      return ProfileValidationIssue.countryCodeInvalid;
    }
    return null;
  }

  static ProfileValidationIssue? validateCoordinates({
    required double? latitude,
    required double? longitude,
  }) {
    if (latitude == null && longitude == null) {
      return null;
    }
    if (latitude == null || longitude == null) {
      return ProfileValidationIssue.coordinatesMustBePaired;
    }
    if (latitude.isNaN || latitude < -90 || latitude > 90) {
      return ProfileValidationIssue.latitudeOutOfRange;
    }
    if (longitude.isNaN || longitude < -180 || longitude > 180) {
      return ProfileValidationIssue.longitudeOutOfRange;
    }
    return null;
  }

  static ProfileValidationIssue? validateSearchRadiusKm(int? radiusKm) {
    if (radiusKm == null) {
      return null;
    }
    if (radiusKm < minSearchRadiusKm || radiusKm > maxSearchRadiusKm) {
      return ProfileValidationIssue.searchRadiusOutOfRange;
    }
    return null;
  }

  static ProfileValidationIssue? validateIntentions(List<String> intentions) {
    if (intentions.length < minIntentionsCount ||
        intentions.length > maxIntentionsCount) {
      return ProfileValidationIssue.intentionsCountOutOfRange;
    }
    return null;
  }

  static ProfileValidationIssue? validateValues(List<String> values) {
    if (values.length < minValuesCount || values.length > maxValuesCount) {
      return ProfileValidationIssue.valuesCountOutOfRange;
    }
    return null;
  }

  static ProfileValidationIssue? validateAgeRange(int min, int max) {
    if (min < minAge || max > maxAge || min > max) {
      return ProfileValidationIssue.ageRangeInvalid;
    }
    return null;
  }

  static List<ProfileValidationIssue> validateUpsertInput(
    UpsertProfileInput input,
  ) {
    final issues = <ProfileValidationIssue?>[
      validateDisplayName(input.displayName),
      validateBio(input.bio),
      validateCity(input.city),
      validateCountryCode(input.countryCode),
      validateCoordinates(
        latitude: input.latitude,
        longitude: input.longitude,
      ),
      validateSearchRadiusKm(input.searchRadiusKm),
      validateIntentions(input.intentions),
      validateValues(input.values),
      validateAgeRange(input.ageRangeMin, input.ageRangeMax),
    ];
    return issues.whereType<ProfileValidationIssue>().toList();
  }

  /// Returns `true` when [consentType] is granted and not revoked.
  static bool hasActiveConsent(
    List<UserConsent> consents,
    ProfileConsentType consentType,
  ) {
    for (final consent in consents) {
      if (consent.consentType == consentType && consent.isActive) {
        return true;
      }
    }
    return false;
  }

  /// Returns `true` when all mandatory RGPD & 18+ consents are active (R4).
  static bool hasMandatoryConsents(List<UserConsent> consents) {
    return hasActiveConsent(consents, ProfileConsentType.termsOfService) &&
        hasActiveConsent(consents, ProfileConsentType.privacyPolicy) &&
        hasActiveConsent(consents, ProfileConsentType.ageDeclaration18Plus);
  }

  /// R3 & R4: Selecting `WITH_FAITH` requires explicit `SENSITIVE_DATA_FAITH_AND_VALUES`.
  static bool requiresFaithConsentModal({
    required ProfileFaithPreference desiredFaith,
    required List<UserConsent> consents,
  }) {
    if (desiredFaith != ProfileFaithPreference.withFaith) {
      return false;
    }
    return !hasActiveConsent(
      consents,
      ProfileConsentType.sensitiveDataFaithAndValues,
    );
  }

  /// R3: Revoking spiritual consent reverts `faithPreference` to `WITHOUT_FAITH`
  /// without blocking full access to suggestions, matches, or journeys.
  static ProfileFaithPreference faithPreferenceAfterConsentChange({
    required ProfileFaithPreference currentFaith,
    required ProfileConsentType consentType,
    required bool granted,
  }) {
    if (consentType == ProfileConsentType.sensitiveDataFaithAndValues &&
        !granted &&
        currentFaith == ProfileFaithPreference.withFaith) {
      return ProfileFaithPreference.withoutFaith;
    }
    return currentFaith;
  }
}
