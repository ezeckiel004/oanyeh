import 'profile_enums.dart';

/// Timestamped RGPD consent entry returned by `/api/v1/profile/consents`.
class UserConsent {
  const UserConsent({
    required this.consentType,
    required this.policyVersion,
    required this.granted,
    required this.grantedAt,
    this.revokedAt,
  });

  final ProfileConsentType consentType;
  final String policyVersion;
  final bool granted;
  final DateTime grantedAt;
  final DateTime? revokedAt;

  bool get isActive => granted && revokedAt == null;

  UserConsent copyWith({
    ProfileConsentType? consentType,
    String? policyVersion,
    bool? granted,
    DateTime? grantedAt,
    DateTime? revokedAt,
    bool clearRevokedAt = false,
  }) {
    return UserConsent(
      consentType: consentType ?? this.consentType,
      policyVersion: policyVersion ?? this.policyVersion,
      granted: granted ?? this.granted,
      grantedAt: grantedAt ?? this.grantedAt,
      revokedAt: clearRevokedAt ? null : (revokedAt ?? this.revokedAt),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is UserConsent &&
            other.consentType == consentType &&
            other.policyVersion == policyVersion &&
            other.granted == granted &&
            other.grantedAt == grantedAt &&
            other.revokedAt == revokedAt;
  }

  @override
  int get hashCode => Object.hash(
        consentType,
        policyVersion,
        granted,
        grantedAt,
        revokedAt,
      );
}

/// Request payload to grant or revoke an explicit consent.
class RecordConsentInput {
  const RecordConsentInput({
    required this.consentType,
    required this.policyVersion,
    required this.granted,
  });

  final ProfileConsentType consentType;
  final String policyVersion;
  final bool granted;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is RecordConsentInput &&
            other.consentType == consentType &&
            other.policyVersion == policyVersion &&
            other.granted == granted;
  }

  @override
  int get hashCode => Object.hash(consentType, policyVersion, granted);
}
