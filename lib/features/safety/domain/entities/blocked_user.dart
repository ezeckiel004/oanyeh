/// Represents a user blocked by the authenticated account (`/api/v1/blocks`).
class BlockedUser {
  const BlockedUser({
    required this.blockedUserId,
    required this.displayName,
    required this.createdAt,
  });

  final String blockedUserId;
  final String displayName;
  final DateTime createdAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is BlockedUser &&
            other.blockedUserId == blockedUserId &&
            other.displayName == displayName &&
            other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(blockedUserId, displayName, createdAt);
}
