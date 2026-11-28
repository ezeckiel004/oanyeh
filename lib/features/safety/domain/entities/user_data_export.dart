import 'dart:convert';

/// Authenticated user's account fields included in the RGPD export.
class ExportedAccount {
  const ExportedAccount({
    required this.id,
    required this.email,
    required this.role,
    required this.status,
    required this.emailVerified,
    required this.phoneVerified,
    required this.hasCompletedProfile,
    required this.createdAt,
  });

  final String id;
  final String email;
  final String role;
  final String status;
  final bool emailVerified;
  final bool phoneVerified;
  final bool hasCompletedProfile;
  final DateTime createdAt;

  Map<String, Object?> toJsonMap() {
    return <String, Object?>{
      'id': id,
      'email': email,
      'role': role,
      'status': status,
      'emailVerified': emailVerified,
      'phoneVerified': phoneVerified,
      'hasCompletedProfile': hasCompletedProfile,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ExportedAccount &&
            other.id == id &&
            other.email == email &&
            other.role == role &&
            other.status == status &&
            other.emailVerified == emailVerified &&
            other.phoneVerified == phoneVerified &&
            other.hasCompletedProfile == hasCompletedProfile &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(
        id,
        email,
        role,
        status,
        emailVerified,
        phoneVerified,
        hasCompletedProfile,
        createdAt,
      );
}

/// Caller's own profile snapshot included in the RGPD export.
class ExportedProfile {
  const ExportedProfile({
    required this.userId,
    required this.displayName,
    this.bio,
    this.city,
    required this.countryCode,
    required this.hasCoordinates,
    this.searchRadiusKm,
    this.avatarUrl,
    required this.age,
    required this.gender,
    required this.seekingGenders,
    required this.relationshipMode,
    required this.faithPreference,
    required this.intentions,
    required this.values,
    required this.ageRangeMin,
    required this.ageRangeMax,
    required this.isDiscoverable,
    required this.updatedAt,
  });

  final String userId;
  final String displayName;
  final String? bio;
  final String? city;
  final String countryCode;
  final bool hasCoordinates;
  final int? searchRadiusKm;
  final String? avatarUrl;
  final int age;
  final String gender;
  final List<String> seekingGenders;
  final String relationshipMode;
  final String faithPreference;
  final List<String> intentions;
  final List<String> values;
  final int ageRangeMin;
  final int ageRangeMax;
  final bool isDiscoverable;
  final DateTime updatedAt;

  Map<String, Object?> toJsonMap() {
    return <String, Object?>{
      'userId': userId,
      'displayName': displayName,
      'bio': bio,
      'city': city,
      'countryCode': countryCode,
      'hasCoordinates': hasCoordinates,
      'searchRadiusKm': searchRadiusKm,
      'avatarUrl': avatarUrl,
      'age': age,
      'gender': gender,
      'seekingGenders': seekingGenders,
      'relationshipMode': relationshipMode,
      'faithPreference': faithPreference,
      'intentions': intentions,
      'values': values,
      'ageRangeMin': ageRangeMin,
      'ageRangeMax': ageRangeMax,
      'isDiscoverable': isDiscoverable,
      'updatedAt': updatedAt.toUtc().toIso8601String(),
    };
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ExportedProfile &&
            other.userId == userId &&
            other.displayName == displayName &&
            other.bio == bio &&
            other.city == city &&
            other.countryCode == countryCode &&
            other.hasCoordinates == hasCoordinates &&
            other.searchRadiusKm == searchRadiusKm &&
            other.avatarUrl == avatarUrl &&
            other.age == age &&
            other.gender == gender &&
            _listEquals(other.seekingGenders, seekingGenders) &&
            other.relationshipMode == relationshipMode &&
            other.faithPreference == faithPreference &&
            _listEquals(other.intentions, intentions) &&
            _listEquals(other.values, values) &&
            other.ageRangeMin == ageRangeMin &&
            other.ageRangeMax == ageRangeMax &&
            other.isDiscoverable == isDiscoverable &&
            other.updatedAt == updatedAt;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        userId,
        displayName,
        bio,
        city,
        countryCode,
        hasCoordinates,
        searchRadiusKm,
        avatarUrl,
        age,
        gender,
        Object.hashAll(seekingGenders),
        relationshipMode,
        faithPreference,
        Object.hashAll(intentions),
        Object.hashAll(values),
        ageRangeMin,
        ageRangeMax,
        isDiscoverable,
        updatedAt,
      ]);
}

/// Consent record included in the RGPD export.
class ExportedConsent {
  const ExportedConsent({
    required this.consentType,
    required this.policyVersion,
    required this.granted,
    required this.grantedAt,
    this.revokedAt,
  });

  final String consentType;
  final String policyVersion;
  final bool granted;
  final DateTime grantedAt;
  final DateTime? revokedAt;

  Map<String, Object?> toJsonMap() {
    return <String, Object?>{
      'consentType': consentType,
      'policyVersion': policyVersion,
      'granted': granted,
      'grantedAt': grantedAt.toUtc().toIso8601String(),
      'revokedAt': revokedAt?.toUtc().toIso8601String(),
    };
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ExportedConsent &&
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

/// Caller's own journey answer included in the RGPD export (never partner answers — R1).
class ExportedOwnAnswer {
  const ExportedOwnAnswer({
    required this.journeyId,
    required this.tierNumber,
    required this.promptText,
    this.selectedOptionLabel,
    this.textResponse,
    required this.submittedAt,
  });

  final String journeyId;
  final int tierNumber;
  final String promptText;
  final String? selectedOptionLabel;
  final String? textResponse;
  final DateTime submittedAt;

  Map<String, Object?> toJsonMap() {
    return <String, Object?>{
      'journeyId': journeyId,
      'tierNumber': tierNumber,
      'promptText': promptText,
      'selectedOptionLabel': selectedOptionLabel,
      'textResponse': textResponse,
      'submittedAt': submittedAt.toUtc().toIso8601String(),
    };
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ExportedOwnAnswer &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.promptText == promptText &&
            other.selectedOptionLabel == selectedOptionLabel &&
            other.textResponse == textResponse &&
            other.submittedAt == submittedAt;
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        tierNumber,
        promptText,
        selectedOptionLabel,
        textResponse,
        submittedAt,
      );
}

/// Caller's own chat message included in the RGPD export.
class ExportedOwnMessage {
  const ExportedOwnMessage({
    required this.conversationId,
    required this.body,
    required this.createdAt,
  });

  final String conversationId;
  final String body;
  final DateTime createdAt;

  Map<String, Object?> toJsonMap() {
    return <String, Object?>{
      'conversationId': conversationId,
      'body': body,
      'createdAt': createdAt.toUtc().toIso8601String(),
    };
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ExportedOwnMessage &&
            other.conversationId == conversationId &&
            other.body == body &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(conversationId, body, createdAt);
}

/// Complete RGPD data archive containing strictly the caller's own data (R1 & R4).
class UserDataExport {
  const UserDataExport({
    required this.exportedAt,
    required this.account,
    this.profile,
    required this.consents,
    required this.ownAnswers,
    required this.ownMessages,
  });

  final DateTime exportedAt;
  final ExportedAccount account;
  final ExportedProfile? profile;
  final List<ExportedConsent> consents;
  final List<ExportedOwnAnswer> ownAnswers;
  final List<ExportedOwnMessage> ownMessages;

  Map<String, Object?> toJsonMap() {
    return <String, Object?>{
      'exportedAt': exportedAt.toUtc().toIso8601String(),
      'account': account.toJsonMap(),
      'profile': profile?.toJsonMap(),
      'consents': consents.map((c) => c.toJsonMap()).toList(growable: false),
      'ownAnswers':
          ownAnswers.map((a) => a.toJsonMap()).toList(growable: false),
      'ownMessages':
          ownMessages.map((m) => m.toJsonMap()).toList(growable: false),
    };
  }

  String toPrettyJson() {
    const encoder = JsonEncoder.withIndent('  ');
    return encoder.convert(toJsonMap());
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is UserDataExport &&
            other.exportedAt == exportedAt &&
            other.account == account &&
            other.profile == profile &&
            _listEquals(other.consents, consents) &&
            _listEquals(other.ownAnswers, ownAnswers) &&
            _listEquals(other.ownMessages, ownMessages);
  }

  @override
  int get hashCode => Object.hash(
        exportedAt,
        account,
        profile,
        Object.hashAll(consents),
        Object.hashAll(ownAnswers),
        Object.hashAll(ownMessages),
      );
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (identical(a, b)) {
    return true;
  }
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
