import 'profile_enums.dart';

/// Input payload for creating or updating the authenticated user's profile.
class UpsertProfileInput {
  const UpsertProfileInput({
    required this.displayName,
    this.bio,
    this.city,
    this.countryCode = 'FR',
    this.latitude,
    this.longitude,
    this.searchRadiusKm,
    this.avatarUrl,
    required this.gender,
    this.seekingGenders = const <ProfileGender>[],
    required this.relationshipMode,
    required this.faithPreference,
    required this.intentions,
    required this.values,
    this.ageRangeMin = 18,
    this.ageRangeMax = 99,
    this.isDiscoverable = true,
  });

  final String displayName;
  final String? bio;
  final String? city;
  final String countryCode;
  final double? latitude;
  final double? longitude;
  final int? searchRadiusKm;
  final String? avatarUrl;
  final ProfileGender gender;
  final List<ProfileGender> seekingGenders;
  final ProfileRelationshipMode relationshipMode;
  final ProfileFaithPreference faithPreference;
  final List<String> intentions;
  final List<String> values;
  final int ageRangeMin;
  final int ageRangeMax;
  final bool isDiscoverable;

  UpsertProfileInput copyWith({
    String? displayName,
    String? bio,
    bool clearBio = false,
    String? city,
    bool clearCity = false,
    String? countryCode,
    double? latitude,
    bool clearLatitude = false,
    double? longitude,
    bool clearLongitude = false,
    int? searchRadiusKm,
    bool clearSearchRadiusKm = false,
    String? avatarUrl,
    bool clearAvatarUrl = false,
    ProfileGender? gender,
    List<ProfileGender>? seekingGenders,
    ProfileRelationshipMode? relationshipMode,
    ProfileFaithPreference? faithPreference,
    List<String>? intentions,
    List<String>? values,
    int? ageRangeMin,
    int? ageRangeMax,
    bool? isDiscoverable,
  }) {
    return UpsertProfileInput(
      displayName: displayName ?? this.displayName,
      bio: clearBio ? null : (bio ?? this.bio),
      city: clearCity ? null : (city ?? this.city),
      countryCode: countryCode ?? this.countryCode,
      latitude: clearLatitude ? null : (latitude ?? this.latitude),
      longitude: clearLongitude ? null : (longitude ?? this.longitude),
      searchRadiusKm: clearSearchRadiusKm
          ? null
          : (searchRadiusKm ?? this.searchRadiusKm),
      avatarUrl: clearAvatarUrl ? null : (avatarUrl ?? this.avatarUrl),
      gender: gender ?? this.gender,
      seekingGenders: seekingGenders ?? this.seekingGenders,
      relationshipMode: relationshipMode ?? this.relationshipMode,
      faithPreference: faithPreference ?? this.faithPreference,
      intentions: intentions ?? this.intentions,
      values: values ?? this.values,
      ageRangeMin: ageRangeMin ?? this.ageRangeMin,
      ageRangeMax: ageRangeMax ?? this.ageRangeMax,
      isDiscoverable: isDiscoverable ?? this.isDiscoverable,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is UpsertProfileInput &&
            other.displayName == displayName &&
            other.bio == bio &&
            other.city == city &&
            other.countryCode == countryCode &&
            other.latitude == latitude &&
            other.longitude == longitude &&
            other.searchRadiusKm == searchRadiusKm &&
            other.avatarUrl == avatarUrl &&
            other.gender == gender &&
            _listEquals(other.seekingGenders, seekingGenders) &&
            other.relationshipMode == relationshipMode &&
            other.faithPreference == faithPreference &&
            _listEquals(other.intentions, intentions) &&
            _listEquals(other.values, values) &&
            other.ageRangeMin == ageRangeMin &&
            other.ageRangeMax == ageRangeMax &&
            other.isDiscoverable == isDiscoverable;
  }

  @override
  int get hashCode => Object.hashAll(<Object?>[
        displayName,
        bio,
        city,
        countryCode,
        latitude,
        longitude,
        searchRadiusKm,
        avatarUrl,
        gender,
        Object.hashAll(seekingGenders),
        relationshipMode,
        faithPreference,
        Object.hashAll(intentions),
        Object.hashAll(values),
        ageRangeMin,
        ageRangeMax,
        isDiscoverable,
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
