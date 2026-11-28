/// Reference label dictionary loaded from `/api/v1/profile/reference-data`
/// to translate intention and value keys in discovery cards, with raw fallback.
class DiscoveryReferenceLabels {
  const DiscoveryReferenceLabels({
    this.intentions = const <String, String>{},
    this.values = const <String, String>{},
  });

  final Map<String, String> intentions;
  final Map<String, String> values;

  String resolveIntention(String rawKeyOrLabel) {
    return intentions[rawKeyOrLabel] ?? rawKeyOrLabel;
  }

  String resolveValue(String rawKeyOrLabel) {
    return values[rawKeyOrLabel] ?? rawKeyOrLabel;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DiscoveryReferenceLabels &&
            _mapEquals(other.intentions, intentions) &&
            _mapEquals(other.values, values);
  }

  @override
  int get hashCode => Object.hash(
        Object.hashAll(intentions.entries.map((e) => Object.hash(e.key, e.value))),
        Object.hashAll(values.entries.map((e) => Object.hash(e.key, e.value))),
      );
}

bool _mapEquals(Map<String, String> a, Map<String, String> b) {
  if (identical(a, b)) {
    return true;
  }
  if (a.length != b.length) {
    return false;
  }
  for (final entry in a.entries) {
    if (b[entry.key] != entry.value) {
      return false;
    }
  }
  return true;
}
