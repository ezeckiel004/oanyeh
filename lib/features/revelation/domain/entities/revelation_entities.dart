import 'revelation_enums.dart';

/// Public view of a single participant's revealed answer (R1).
class RevealedAnswer {
  const RevealedAnswer({
    required this.answerId,
    required this.submittedAt,
    this.selectedOptionKey,
    this.selectedOptionLabel,
    this.textResponse,
  });

  final String answerId;
  final String? selectedOptionKey;
  final String? selectedOptionLabel;
  final String? textResponse;
  final DateTime submittedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is RevealedAnswer &&
            other.answerId == answerId &&
            other.selectedOptionKey == selectedOptionKey &&
            other.selectedOptionLabel == selectedOptionLabel &&
            other.textResponse == textResponse &&
            other.submittedAt == submittedAt;
  }

  @override
  int get hashCode => Object.hash(
        answerId,
        selectedOptionKey,
        selectedOptionLabel,
        textResponse,
        submittedAt,
      );
}

/// Question paired with both participants' revealed answers for a completed tier (R1).
class RevealedQuestionPair {
  const RevealedQuestionPair({
    required this.journeyQuestionId,
    required this.orderIndex,
    required this.category,
    required this.promptText,
    required this.myAnswer,
    required this.partnerAnswer,
  });

  final String journeyQuestionId;
  final int orderIndex;
  final RevelationQuestionCategory category;
  final String promptText;
  final RevealedAnswer myAnswer;
  final RevealedAnswer partnerAnswer;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is RevealedQuestionPair &&
            other.journeyQuestionId == journeyQuestionId &&
            other.orderIndex == orderIndex &&
            other.category == category &&
            other.promptText == promptText &&
            other.myAnswer == myAnswer &&
            other.partnerAnswer == partnerAnswer;
  }

  @override
  int get hashCode => Object.hash(
        journeyQuestionId,
        orderIndex,
        category,
        promptText,
        myAnswer,
        partnerAnswer,
      );
}

/// Full revealed answers payload returned by `GET /journeys/{id}/tiers/{k}/revelation` (R1, R2).
class TierRevelation {
  const TierRevelation({
    required this.journeyId,
    required this.tierNumber,
    required this.totalTiers,
    required this.revealedAt,
    required this.nextTierUnlocked,
    required this.items,
    this.nextTierNumber,
  });

  final String journeyId;
  final int tierNumber;
  final int totalTiers;
  final DateTime revealedAt;
  final bool nextTierUnlocked;
  final int? nextTierNumber;
  final List<RevealedQuestionPair> items;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TierRevelation &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.totalTiers == totalTiers &&
            other.revealedAt == revealedAt &&
            other.nextTierUnlocked == nextTierUnlocked &&
            other.nextTierNumber == nextTierNumber &&
            _listEquals(other.items, items);
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        tierNumber,
        totalTiers,
        revealedAt,
        nextTierUnlocked,
        nextTierNumber,
        Object.hashAll(items),
      );
}

/// Non-judgmental descriptive summary for a completed tier (D3, R5).
class TierSummary {
  const TierSummary({
    required this.journeyId,
    required this.tierNumber,
    required this.status,
    required this.source,
    required this.sharedPoints,
    required this.topicsToExplore,
    required this.suggestedIcebreakers,
    this.headline,
    this.summaryText,
    this.convergencePercentage,
    this.generatedAt,
  });

  final String journeyId;
  final int tierNumber;
  final RevelationSummaryStatus status;
  final RevelationSummarySource source;
  final String? headline;
  final String? summaryText;
  final List<String> sharedPoints;
  final List<String> topicsToExplore;
  final List<String> suggestedIcebreakers;
  final int? convergencePercentage;
  final DateTime? generatedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TierSummary &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.status == status &&
            other.source == source &&
            other.headline == headline &&
            other.summaryText == summaryText &&
            _listEquals(other.sharedPoints, sharedPoints) &&
            _listEquals(other.topicsToExplore, topicsToExplore) &&
            _listEquals(other.suggestedIcebreakers, suggestedIcebreakers) &&
            other.convergencePercentage == convergencePercentage &&
            other.generatedAt == generatedAt;
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        tierNumber,
        status,
        source,
        headline,
        summaryText,
        Object.hashAll(sharedPoints),
        Object.hashAll(topicsToExplore),
        Object.hashAll(suggestedIcebreakers),
        convergencePercentage,
        generatedAt,
      );
}

/// Display names of the two participants for card headers (best-effort, no PII).
class RevelationParticipants {
  const RevelationParticipants({
    this.myDisplayName,
    this.partnerDisplayName,
    this.journeyStatus = RevelationJourneyStatus.active,
  });

  final String? myDisplayName;
  final String? partnerDisplayName;
  final RevelationJourneyStatus journeyStatus;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is RevelationParticipants &&
            other.myDisplayName == myDisplayName &&
            other.partnerDisplayName == partnerDisplayName &&
            other.journeyStatus == journeyStatus;
  }

  @override
  int get hashCode =>
      Object.hash(myDisplayName, partnerDisplayName, journeyStatus);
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
