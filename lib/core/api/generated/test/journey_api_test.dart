import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for JourneyApi
void main() {
  final instance = OanyehApi().getJourneyApi();

  group(JourneyApi, () {
    // Récupère le parcours associé à un match
    //
    //Future<JourneyDetailResponse> journeyGetJourneyByMatch(String matchId) async
    test('test journeyGetJourneyByMatch', () async {
      // TODO
    });

    // Récupère la vue d'ensemble d'un parcours et l'état de ses paliers
    //
    //Future<JourneyDetailResponse> journeyGetJourneyDetail(String journeyId) async
    test('test journeyGetJourneyDetail', () async {
      // TODO
    });

    // Récupère les questions d'un palier et l'avancement. R1 : n'expose JAMAIS les réponses du partenaire (même après révélation, utiliser /revelation). R2 : retourne 403 TIER_LOCKED si le palier est encore verrouillé. 
    //
    //Future<TierDetailResponse> journeyGetTierDetail(String journeyId, int tierNumber) async
    test('test journeyGetTierDetail', () async {
      // TODO
    });

    // Liste les parcours à deux de l'utilisateur
    //
    //Future<JourneyListResponse> journeyListMyJourneys({ int page, int limit }) async
    test('test journeyListMyJourneys', () async {
      // TODO
    });

  });
}
