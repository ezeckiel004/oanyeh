/// Normalized incoming push notification payload used across foreground & tap flows.
class PushNotificationMessage {
  const PushNotificationMessage({
    required this.title,
    required this.body,
    this.route,
    this.type,
  });

  final String title;
  final String body;
  final String? route;
  final String? type;

  factory PushNotificationMessage.fromRaw({
    String? title,
    String? body,
    Map<String, dynamic> data = const <String, dynamic>{},
  }) {
    final resolvedTitle =
        (title?.trim().isNotEmpty ?? false)
            ? title!.trim()
            : 'OANYEH';
    final resolvedBody = body?.trim() ?? '';
    final rawRoute = data['route']?.toString();
    final rawType = data['type']?.toString().trim();

    return PushNotificationMessage(
      title: resolvedTitle,
      body: resolvedBody,
      route: trySanitizeInternalRoute(rawRoute),
      type: (rawType == null || rawType.isEmpty) ? null : rawType,
    );
  }

  /// Strictly allows known internal app paths to avoid unsafe external redirects.
  static String? trySanitizeInternalRoute(String? rawRoute) {
    if (rawRoute == null) {
      return null;
    }
    final trimmed = rawRoute.trim();
    if (trimmed.isEmpty ||
        !trimmed.startsWith('/') ||
        trimmed.startsWith('//') ||
        trimmed.contains('..') ||
        trimmed.contains('://')) {
      return null;
    }

    if (trimmed == '/matches' ||
        trimmed == '/discovery' ||
        trimmed == '/conversations') {
      return trimmed;
    }

    if (trimmed.startsWith('/conversations/') &&
        trimmed.length > '/conversations/'.length) {
      return trimmed;
    }

    if (trimmed.startsWith('/journeys/') &&
        trimmed.length > '/journeys/'.length) {
      return trimmed;
    }

    return null;
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PushNotificationMessage &&
            other.title == title &&
            other.body == body &&
            other.route == route &&
            other.type == type;
  }

  @override
  int get hashCode => Object.hash(title, body, route, type);
}
