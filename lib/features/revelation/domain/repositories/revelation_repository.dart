import '../entities/revelation_entities.dart';
import '../entities/revelation_realtime_event.dart';

/// Domain contract for fetching revealed answers, tier summaries, participant
/// labels, and subscribing to real-time summary readiness events (R1, R5).
abstract interface class RevelationRepository {
  Future<TierRevelation> getTierRevelation({
    required String journeyId,
    required int tierNumber,
  });

  Future<TierSummary> getTierSummary({
    required String journeyId,
    required int tierNumber,
  });

  /// Best-effort participant display names and journey status. Never fails the
  /// revelation screen if unavailable.
  Future<RevelationParticipants?> getParticipants(String journeyId);

  Future<void> subscribeToJourney(String journeyId);

  Future<void> unsubscribeFromJourney(String journeyId);

  Stream<RevelationRealtimeEvent> watchRevelationEvents(String journeyId);
}
