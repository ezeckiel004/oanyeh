import 'daily_suggestion.dart';
import 'discovery_enums.dart';

/// Pure domain rules for daily discovery quotas, D7 location filter, and match mode choices.
abstract final class DiscoveryPolicy {
  static const int minRadiusKm = 5;
  static const int maxRadiusKm = 500;
  static const int defaultRadiusKm = 50;
  static const int defaultDailyLimit = 5;
  static const int defaultPageSize = 20;

  static int clampRadiusKm(int radiusKm) {
    return radiusKm.clamp(minRadiusKm, maxRadiusKm);
  }

  /// Returns `true` when the partner accepts both dating and friendship,
  /// requiring the user to pick an effective [DiscoveryMatchMode] on `INTERESTED`.
  static bool requiresModeChoice(DiscoveryRelationshipMode partnerMode) {
    return partnerMode == DiscoveryRelationshipMode.both;
  }

  static List<DiscoveryMatchMode> compatibleModesFor(
    DiscoveryRelationshipMode partnerMode,
  ) {
    return switch (partnerMode) {
      DiscoveryRelationshipMode.dating => const <DiscoveryMatchMode>[
          DiscoveryMatchMode.dating,
        ],
      DiscoveryRelationshipMode.friendship => const <DiscoveryMatchMode>[
          DiscoveryMatchMode.friendship,
        ],
      DiscoveryRelationshipMode.both ||
      DiscoveryRelationshipMode.unknown =>
        const <DiscoveryMatchMode>[
          DiscoveryMatchMode.dating,
          DiscoveryMatchMode.friendship,
        ],
    };
  }

  static DiscoveryMatchMode defaultModeFor(
    DiscoveryRelationshipMode partnerMode,
  ) {
    return partnerMode == DiscoveryRelationshipMode.friendship
        ? DiscoveryMatchMode.friendship
        : DiscoveryMatchMode.dating;
  }

  static bool isQuotaExhausted({
    required int remainingQuota,
    required List<DailySuggestion> undecidedItems,
  }) {
    return remainingQuota <= 0 && undecidedItems.isEmpty;
  }
}
