/// Gender identity options supported by OANYEH profile contracts.
enum ProfileGender {
  woman('WOMAN'),
  man('MAN'),
  nonBinary('NON_BINARY'),
  preferNotToSay('PREFER_NOT_TO_SAY'),
  unknown('UNKNOWN');

  const ProfileGender(this.wireName);

  final String wireName;
}

/// Relationship modes supported by OANYEH matching and journeys.
enum ProfileRelationshipMode {
  dating('DATING'),
  friendship('FRIENDSHIP'),
  both('BOTH'),
  unknown('UNKNOWN');

  const ProfileRelationshipMode(this.wireName);

  final String wireName;
}

/// Spiritual content preference (R3).
enum ProfileFaithPreference {
  withFaith('WITH_FAITH'),
  withoutFaith('WITHOUT_FAITH'),
  unknown('UNKNOWN');

  const ProfileFaithPreference(this.wireName);

  final String wireName;
}

/// RGPD consent categories tracked by `/api/v1/profile/consents` (R4).
enum ProfileConsentType {
  termsOfService('TERMS_OF_SERVICE', isMandatory: true),
  privacyPolicy('PRIVACY_POLICY', isMandatory: true),
  ageDeclaration18Plus('AGE_DECLARATION_18_PLUS', isMandatory: true),
  sensitiveDataFaithAndValues(
    'SENSITIVE_DATA_FAITH_AND_VALUES',
    isMandatory: false,
  ),
  aiSummaryProcessing('AI_SUMMARY_PROCESSING', isMandatory: false),
  unknown('UNKNOWN', isMandatory: false);

  const ProfileConsentType(this.wireName, {required this.isMandatory});

  final String wireName;
  final bool isMandatory;
}
