/// Key/label reference item loaded from `/api/v1/profile/reference-data`.
class ProfileReferenceItem {
  const ProfileReferenceItem({
    required this.key,
    required this.label,
  });

  final String key;
  final String label;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ProfileReferenceItem && other.key == key && other.label == label;
  }

  @override
  int get hashCode => Object.hash(key, label);
}

/// Reference catalog of available values and intentions for profile editing.
class ProfileReferenceData {
  const ProfileReferenceData({
    required this.values,
    required this.intentions,
  });

  final List<ProfileReferenceItem> values;
  final List<ProfileReferenceItem> intentions;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ProfileReferenceData &&
            _listEquals(other.values, values) &&
            _listEquals(other.intentions, intentions);
  }

  @override
  int get hashCode => Object.hash(
        Object.hashAll(values),
        Object.hashAll(intentions),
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
