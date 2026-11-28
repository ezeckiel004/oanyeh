import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for SummaryApi
void main() {
  final instance = OanyehApi().getSummaryApi();

  group(SummaryApi, () {
    // Récupère le résumé de compatibilité descriptif (R5) du palier. R1 : retourne 403 TIER_NOT_REVEALED tant que le palier n'est pas complété par les deux. 
    //
    //Future<TierSummaryResponse> summaryGetTierSummary(String journeyId, int tierNumber) async
    test('test summaryGetTierSummary', () async {
      // TODO
    });

  });
}
