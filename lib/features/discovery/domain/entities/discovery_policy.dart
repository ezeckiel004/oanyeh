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
    return requiresModeChoiceForPair(
      myMode: null,
      partnerMode: partnerMode,
    );
  }

  /// Returns `true` when the intersection `myMode ∩ partnerMode` leaves more than
  /// one compatible mode (`DATING` and `FRIENDSHIP`).
  static bool requiresModeChoiceForPair({
    required DiscoveryRelationshipMode? myMode,
    required DiscoveryRelationshipMode partnerMode,
  }) {
    return compatibleModesForPair(
          myMode: myMode,
          partnerMode: partnerMode,
        ).length >
        1;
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

  /// Computes `myMode ∩ partnerMode` with graceful fallback to [partnerMode]
  /// when the current user's mode is unavailable or disjoint.
  static List<DiscoveryMatchMode> compatibleModesForPair({
    required DiscoveryRelationshipMode? myMode,
    required DiscoveryRelationshipMode partnerMode,
  }) {
    final partnerModes = compatibleModesFor(partnerMode);
    if (myMode == null ||
        myMode == DiscoveryRelationshipMode.unknown ||
        myMode == DiscoveryRelationshipMode.both) {
      return partnerModes;
    }

    final myModes = compatibleModesFor(myMode);
    final intersection = partnerModes
        .where((DiscoveryMatchMode mode) => myModes.contains(mode))
        .toList(growable: false);

    if (intersection.isNotEmpty) {
      return intersection;
    }
    return partnerModes;
  }

  static DiscoveryMatchMode defaultModeFor(
    DiscoveryRelationshipMode partnerMode,
  ) {
    return defaultModeForPair(
      myMode: null,
      partnerMode: partnerMode,
    );
  }

  static DiscoveryMatchMode defaultModeForPair({
    required DiscoveryRelationshipMode? myMode,
    required DiscoveryRelationshipMode partnerMode,
  }) {
    return compatibleModesForPair(
      myMode: myMode,
      partnerMode: partnerMode,
    ).first;
  }

  static bool isQuotaExhausted({
    required int remainingQuota,
    required List<DailySuggestion> undecidedItems,
  }) {
    return remainingQuota <= 0 && undecidedItems.isEmpty;
  }
}
