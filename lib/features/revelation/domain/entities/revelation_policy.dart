import 'revelation_entities.dart';
import 'revelation_enums.dart';

/// Pure domain rules for tier revelation navigation, summary display, and
/// non-judgmental convergence percentage clamping (R1, R2, R5, D3).
abstract final class RevelationPolicy {
  static const int minTierNumber = 1;
  static const int maxTierNumber = 30;

  /// Clamps a tier number into `1..totalTiers`.
  static int clampTierNumber(
    int tierNumber, {
    int totalTiers = maxTierNumber,
  }) {
    final upper = totalTiers < minTierNumber ? minTierNumber : totalTiers;
    return tierNumber.clamp(minTierNumber, upper);
  }

  /// Clamps the thematic convergence index into `0..100` (D3, R5).
  static int clampConvergencePercentage(int? rawPercentage) {
    if (rawPercentage == null) {
      return 0;
    }
    return rawPercentage.clamp(0, 100);
  }

  /// Returns `true` when the next tier is unlocked and reachable (R2).
  static bool canAdvanceToNextTier(
    TierRevelation? revelation, {
    RevelationJourneyStatus journeyStatus = RevelationJourneyStatus.active,
  }) {
    if (revelation == null) {
      return false;
    }
    if (journeyStatus == RevelationJourneyStatus.unmatched ||
        journeyStatus == RevelationJourneyStatus.blocked) {
      return false;
    }
    if (!revelation.nextTierUnlocked) {
      return false;
    }
    final next = resolveNextTierNumber(revelation);
    return next <= revelation.totalTiers;
  }

  /// Resolves the next tier number to navigate to when unlocked.
  static int resolveNextTierNumber(TierRevelation revelation) {
    return revelation.nextTierNumber ?? (revelation.tierNumber + 1);
  }

  /// Returns `true` when the duo completed the final tier of the journey.
  static bool isFinalTierCompleted(TierRevelation? revelation) {
    if (revelation == null) {
      return false;
    }
    return !revelation.nextTierUnlocked &&
        revelation.tierNumber >= revelation.totalTiers;
  }

  /// Returns `true` while the summary is still pending async generation.
  static bool isSummaryPending(TierSummary? summary) {
    return summary != null && summary.status == RevelationSummaryStatus.pending;
  }

  /// Extracts non-empty normalized option label and free-text note from [answer].
  static ({String? optionLabel, String? textResponse}) resolveAnswerDisplay(
    RevealedAnswer answer,
  ) {
    final rawOption = answer.selectedOptionLabel?.trim();
    final fallbackKey = answer.selectedOptionKey?.trim();
    final optionLabel = (rawOption != null && rawOption.isNotEmpty)
        ? rawOption
        : ((fallbackKey != null && fallbackKey.isNotEmpty) ? fallbackKey : null);

    final rawText = answer.textResponse?.trim();
    final textResponse =
        (rawText != null && rawText.isNotEmpty) ? rawText : null;

    return (optionLabel: optionLabel, textResponse: textResponse);
  }
}
