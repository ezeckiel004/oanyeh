import 'profile_enums.dart';

/// Authenticated user's complete profile as returned by `/api/v1/profile/me`.
class UserProfile {
  const UserProfile({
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
  final ProfileGender gender;
  final List<ProfileGender> seekingGenders;
  final ProfileRelationshipMode relationshipMode;
  final ProfileFaithPreference faithPreference;
  final List<String> intentions;
  final List<String> values;
  final int ageRangeMin;
  final int ageRangeMax;
  final bool isDiscoverable;
  final DateTime updatedAt;

  UserProfile copyWith({
    String? userId,
    String? displayName,
    String? bio,
    bool clearBio = false,
    String? city,
    bool clearCity = false,
    String? countryCode,
    bool? hasCoordinates,
    int? searchRadiusKm,
    bool clearSearchRadiusKm = false,
    String? avatarUrl,
    bool clearAvatarUrl = false,
    int? age,
    ProfileGender? gender,
    List<ProfileGender>? seekingGenders,
    ProfileRelationshipMode? relationshipMode,
    ProfileFaithPreference? faithPreference,
    List<String>? intentions,
    List<String>? values,
    int? ageRangeMin,
    int? ageRangeMax,
    bool? isDiscoverable,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      bio: clearBio ? null : (bio ?? this.bio),
      city: clearCity ? null : (city ?? this.city),
      countryCode: countryCode ?? this.countryCode,
      hasCoordinates: hasCoordinates ?? this.hasCoordinates,
      searchRadiusKm: clearSearchRadiusKm
          ? null
          : (searchRadiusKm ?? this.searchRadiusKm),
      avatarUrl: clearAvatarUrl ? null : (avatarUrl ?? this.avatarUrl),
      age: age ?? this.age,
      gender: gender ?? this.gender,
      seekingGenders: seekingGenders ?? this.seekingGenders,
      relationshipMode: relationshipMode ?? this.relationshipMode,
      faithPreference: faithPreference ?? this.faithPreference,
      intentions: intentions ?? this.intentions,
      values: values ?? this.values,
      ageRangeMin: ageRangeMin ?? this.ageRangeMin,
      ageRangeMax: ageRangeMax ?? this.ageRangeMax,
      isDiscoverable: isDiscoverable ?? this.isDiscoverable,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is UserProfile &&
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
