import '../entities/reference_item.dart';
import '../entities/upsert_profile_input.dart';
import '../entities/user_consent.dart';
import '../entities/user_profile.dart';

/// Domain boundary for profile, reference catalog, and RGPD consents.
abstract interface class ProfileRepository {
  Future<ProfileReferenceData> getReferenceData();

  /// Returns `null` when the user has not yet created a profile (HTTP 404).
  Future<UserProfile?> getMyProfile();

  Future<UserProfile> upsertMyProfile(UpsertProfileInput input);

  Future<List<UserConsent>> listConsents();

  Future<UserConsent> recordConsent(RecordConsentInput input);
}
