import '../entities/daily_suggestion.dart';
import '../entities/discovery_enums.dart';
import '../entities/discovery_reference_labels.dart';
import '../entities/match_entities.dart';

/// Abstract repository contract for daily discovery suggestions and matches (F3).
abstract interface class DiscoveryRepository {
  Future<DailySuggestionsPage> getDailySuggestions({
    int page = 1,
    int limit = 20,
    DiscoveryLocationMode locationMode = DiscoveryLocationMode.country,
    int? radiusKm,
  });

  Future<DecisionOutcome> submitDecision(SubmitDecisionInput input);

  Future<MatchListPage> listMatches({
    int page = 1,
    int limit = 20,
  });

  Future<List<IncomingInterestItem>> getIncomingInterests();

  Future<List<SearchProfileItem>> searchProfiles(String query);

  Future<void> unmatch(String matchId);

  Future<DiscoveryRelationshipMode?> getMyRelationshipMode();

  Future<DiscoveryReferenceLabels> getReferenceLabels();
}
