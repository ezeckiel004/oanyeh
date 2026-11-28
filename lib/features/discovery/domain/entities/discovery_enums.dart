/// Location filtering mode for daily discovery suggestions (D7).
enum DiscoveryLocationMode {
  country('COUNTRY'),
  radius('RADIUS'),
  unknown('UNKNOWN');

  const DiscoveryLocationMode(this.wireName);

  final String wireName;
}

/// Decision submitted by a user on a daily suggestion.
enum DiscoveryDecisionType {
  interested('INTERESTED'),
  pass('PASS'),
  unknown('UNKNOWN');

  const DiscoveryDecisionType(this.wireName);

  final String wireName;
}

/// Effective mode chosen for a decision or active match.
enum DiscoveryMatchMode {
  dating('DATING'),
  friendship('FRIENDSHIP'),
  unknown('UNKNOWN');

  const DiscoveryMatchMode(this.wireName);

  final String wireName;
}

/// Relationship modes declared on a partner profile.
enum DiscoveryRelationshipMode {
  dating('DATING'),
  friendship('FRIENDSHIP'),
  both('BOTH'),
  unknown('UNKNOWN');

  const DiscoveryRelationshipMode(this.wireName);

  final String wireName;
}

/// Spiritual preference declared on a partner profile (R3).
enum DiscoveryFaithPreference {
  withFaith('WITH_FAITH'),
  withoutFaith('WITHOUT_FAITH'),
  unknown('UNKNOWN');

  const DiscoveryFaithPreference(this.wireName);

  final String wireName;
}

/// Lifecycle status of a match.
enum DiscoveryMatchStatus {
  active('ACTIVE'),
  unmatched('UNMATCHED'),
  blocked('BLOCKED'),
  unknown('UNKNOWN');

  const DiscoveryMatchStatus(this.wireName);

  final String wireName;
}
