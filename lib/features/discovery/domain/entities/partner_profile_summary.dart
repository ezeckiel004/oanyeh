import 'discovery_enums.dart';

/// Public summary of a suggested or matched partner profile (no exact coordinates).
class PartnerProfileSummary {
  const PartnerProfileSummary({
    required this.userId,
    required this.displayName,
    required this.age,
    required this.countryCode,
    required this.relationshipMode,
    required this.faithPreference,
    required this.intentions,
    required this.values,
    this.city,
    this.distanceKm,
    this.bio,
    this.avatarUrl,
  });

  final String userId;
  final String displayName;
  final int age;
  final String? city;
  final String countryCode;
  final int? distanceKm;
  final String? bio;
  final String? avatarUrl;
  final DiscoveryRelationshipMode relationshipMode;
  final DiscoveryFaithPreference faithPreference;
  final List<String> intentions;
  final List<String> values;

  String get initials {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) {
      return '?';
    }
    return trimmed.substring(0, 1).toUpperCase();
  }

  PartnerProfileSummary copyWith({
    String? userId,
    String? displayName,
    int? age,
    String? city,
    bool clearCity = false,
    String? countryCode,
    int? distanceKm,
    bool clearDistanceKm = false,
    String? bio,
    bool clearBio = false,
    String? avatarUrl,
    bool clearAvatarUrl = false,
    DiscoveryRelationshipMode? relationshipMode,
    DiscoveryFaithPreference? faithPreference,
    List<String>? intentions,
    List<String>? values,
  }) {
    return PartnerProfileSummary(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      age: age ?? this.age,
      city: clearCity ? null : (city ?? this.city),
      countryCode: countryCode ?? this.countryCode,
      distanceKm: clearDistanceKm ? null : (distanceKm ?? this.distanceKm),
      bio: clearBio ? null : (bio ?? this.bio),
      avatarUrl: clearAvatarUrl ? null : (avatarUrl ?? this.avatarUrl),
      relationshipMode: relationshipMode ?? this.relationshipMode,
      faithPreference: faithPreference ?? this.faithPreference,
      intentions: intentions ?? this.intentions,
      values: values ?? this.values,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PartnerProfileSummary &&
            other.userId == userId &&
            other.displayName == displayName &&
            other.age == age &&
            other.city == city &&
            other.countryCode == countryCode &&
            other.distanceKm == distanceKm &&
            other.bio == bio &&
            other.avatarUrl == avatarUrl &&
            other.relationshipMode == relationshipMode &&
            other.faithPreference == faithPreference &&
            _listEquals(other.intentions, intentions) &&
            _listEquals(other.values, values);
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        userId,
        displayName,
        age,
        city,
        countryCode,
        distanceKm,
        bio,
        avatarUrl,
        relationshipMode,
        faithPreference,
        Object.hashAll(intentions),
        Object.hashAll(values),
      ]);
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
