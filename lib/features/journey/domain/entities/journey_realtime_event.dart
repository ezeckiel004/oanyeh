import 'journey_enums.dart';

/// Real-time WebSocket events emitted for a duo journey (R1: never carries any
/// partner answer content).
sealed class JourneyRealtimeEvent {
  const JourneyRealtimeEvent({required this.journeyId});

  final String journeyId;
}

/// Emitted when the partner answers a question on an in-progress tier (`journey.partner_answered`).
final class PartnerAnsweredRealtimeEvent extends JourneyRealtimeEvent {
  const PartnerAnsweredRealtimeEvent({
    required super.journeyId,
    required this.tierNumber,
    required this.actorAnsweredCount,
    required this.totalQuestions,
    required this.actorCompletedTier,
    required this.occurredAt,
  });

  final int tierNumber;
  final int actorAnsweredCount;
  final int totalQuestions;
  final bool actorCompletedTier;
  final DateTime occurredAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is PartnerAnsweredRealtimeEvent &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.actorAnsweredCount == actorAnsweredCount &&
            other.totalQuestions == totalQuestions &&
            other.actorCompletedTier == actorCompletedTier &&
            other.occurredAt == occurredAt;
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        tierNumber,
        actorAnsweredCount,
        totalQuestions,
        actorCompletedTier,
        occurredAt,
      );
}

/// Emitted when both participants complete a tier (`journey.tier_revealed`, R1/R2).
final class TierRevealedRealtimeEvent extends JourneyRealtimeEvent {
  const TierRevealedRealtimeEvent({
    required super.journeyId,
    required this.tierNumber,
    required this.journeyCompleted,
    required this.summaryStatus,
    required this.revealedAt,
    this.unlockedTierNumber,
  });

  final int tierNumber;
  final int? unlockedTierNumber;
  final bool journeyCompleted;
  final JourneySummaryStatus summaryStatus;
  final DateTime revealedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TierRevealedRealtimeEvent &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.unlockedTierNumber == unlockedTierNumber &&
            other.journeyCompleted == journeyCompleted &&
            other.summaryStatus == summaryStatus &&
            other.revealedAt == revealedAt;
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        tierNumber,
        unlockedTierNumber,
        journeyCompleted,
        summaryStatus,
        revealedAt,
      );
}

/// Emitted when the journey is closed due to unmatch, block, or account deletion (`journey.status_changed`).
final class JourneyStatusChangedRealtimeEvent extends JourneyRealtimeEvent {
  const JourneyStatusChangedRealtimeEvent({
    required super.journeyId,
    required this.status,
    required this.changedAt,
  });

  final JourneyStatus status;
  final DateTime changedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyStatusChangedRealtimeEvent &&
            other.journeyId == journeyId &&
            other.status == status &&
            other.changedAt == changedAt;
  }

  @override
  int get hashCode => Object.hash(journeyId, status, changedAt);
}
