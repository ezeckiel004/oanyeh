import '../entities/journey_entities.dart';
import '../entities/journey_realtime_event.dart';

/// Abstract repository contract for duo journeys, tiers, answers, and realtime
/// progress notifications (F4).
abstract interface class JourneyRepository {
  Future<JourneyListPage> listJourneys({
    int page = 1,
    int limit = 20,
  });

  Future<JourneyDetail> getJourneyByMatch(String matchId);

  Future<JourneyDetail> getJourneyDetail(String journeyId);

  Future<TierDetail> getTierDetail({
    required String journeyId,
    required int tierNumber,
  });

  Future<SubmitAnswerOutcome> submitAnswer(SubmitAnswerInput input);

  Future<JourneyMyIdentity?> getMyIdentity();

  Future<void> subscribeToJourney(String journeyId);

  Future<void> unsubscribeFromJourney(String journeyId);

  Stream<JourneyRealtimeEvent> watchJourneyEvents(String journeyId);
}
