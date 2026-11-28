import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for MatchingApi
void main() {
  final instance = OanyehApi().getMatchingApi();

  group(MatchingApi, () {
    // Retourne les suggestions quotidiennes dans la limite du quota journalier. D7 : filtrage par pays (`COUNTRY`) par défaut, avec support optionnel par rayon (`RADIUS`) si lat/lng renseignés. 
    //
    //Future<DailySuggestionsResponse> matchingGetDailySuggestions({ int page, int limit, LocationFilterMode locationMode, int radiusKm }) async
    test('test matchingGetDailySuggestions', () async {
      // TODO
    });

    // Liste paginée des matchs actifs de l'utilisateur
    //
    //Future<MatchListResponse> matchingListMatches({ int page, int limit }) async
    test('test matchingListMatches', () async {
      // TODO
    });

    // Enregistre une décision INTERESTED ou PASS sur une suggestion active
    //
    //Future<SubmitDecisionResponse> matchingSubmitDecision(SubmitDecisionRequest submitDecisionRequest) async
    test('test matchingSubmitDecision', () async {
      // TODO
    });

    // Met fin à un match et clôture le parcours + conversation associés
    //
    //Future matchingUnmatch(String matchId) async
    test('test matchingUnmatch', () async {
      // TODO
    });

  });
}
