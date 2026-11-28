import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for AnswersApi
void main() {
  final instance = OanyehApi().getAnswersApi();

  group(AnswersApi, () {
    // UNIQUE route retournant les réponses du partenaire (R1). Retourne impérativement 403 TIER_NOT_REVEALED tant que les DEUX participants n'ont pas répondu à toutes les questions du palier. 
    //
    //Future<TierRevelationResponse> answersGetTierRevelation(String journeyId, int tierNumber) async
    test('test answersGetTierRevelation', () async {
      // TODO
    });

    // Soumet la réponse de l'utilisateur à une question du palier actif. R1 : ne retourne jamais la réponse du partenaire. R2 : débloque le palier suivant atomiquement si cette réponse clôt le palier pour les deux. 
    //
    //Future<SubmitAnswerResponse> answersSubmitAnswer(String journeyId, int tierNumber, String journeyQuestionId, SubmitAnswerRequest submitAnswerRequest) async
    test('test answersSubmitAnswer', () async {
      // TODO
    });

  });
}
