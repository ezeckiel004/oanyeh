import 'revelation_enums.dart';

/// Real-time WebSocket events relevant to tier revelation and summary generation.
sealed class RevelationRealtimeEvent {
  const RevelationRealtimeEvent({required this.journeyId});

  final String journeyId;
}

/// Emitted when BullMQ finishes generating the tier summary (`journey.summary_ready`).
final class SummaryReadyRealtimeEvent extends RevelationRealtimeEvent {
  const SummaryReadyRealtimeEvent({
    required super.journeyId,
    required this.tierNumber,
    required this.summaryStatus,
    required this.readyAt,
  });

  final int tierNumber;
  final RevelationSummaryStatus summaryStatus;
  final DateTime readyAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SummaryReadyRealtimeEvent &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.summaryStatus == summaryStatus &&
            other.readyAt == readyAt;
  }

  @override
  int get hashCode => Object.hash(journeyId, tierNumber, summaryStatus, readyAt);
}

/// Emitted when the journey is closed due to unmatch, block, or deletion (`journey.status_changed`).
final class RevelationStatusChangedRealtimeEvent
    extends RevelationRealtimeEvent {
  const RevelationStatusChangedRealtimeEvent({
    required super.journeyId,
    required this.status,
    required this.changedAt,
  });

  final RevelationJourneyStatus status;
  final DateTime changedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is RevelationStatusChangedRealtimeEvent &&
            other.journeyId == journeyId &&
            other.status == status &&
            other.changedAt == changedAt;
  }

  @override
  int get hashCode => Object.hash(journeyId, status, changedAt);
}
