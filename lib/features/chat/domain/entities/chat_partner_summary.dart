import 'chat_enums.dart';

/// Pure domain summary of the conversation partner.
class ChatPartnerSummary {
  const ChatPartnerSummary({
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
  final ChatPartnerRelationshipMode relationshipMode;
  final ChatPartnerFaithPreference faithPreference;
  final List<String> intentions;
  final List<String> values;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ChatPartnerSummary &&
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
            _stringListEquals(other.intentions, intentions) &&
            _stringListEquals(other.values, values);
  }

  @override
  int get hashCode => Object.hash(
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
      );
}

bool _stringListEquals(List<String> a, List<String> b) {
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
