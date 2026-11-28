import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for SafetyApi
void main() {
  final instance = OanyehApi().getSafetyApi();

  group(SafetyApi, () {
    // Signale un profil, un message ou une réponse révélée
    //
    //Future<ReportCreatedResponse> safetyCreateReport(CreateReportRequest createReportRequest) async
    test('test safetyCreateReport', () async {
      // TODO
    });

    // Supprime et anonymise immédiatement le compte (droit à l'effacement — R4)
    //
    //Future safetyDeleteMyAccount(DeleteAccountRequest deleteAccountRequest) async
    test('test safetyDeleteMyAccount', () async {
      // TODO
    });

    // Export RGPD JSON des données personnelles propres à l'utilisateur (R4). R1 : n'exporte jamais les réponses d'un partenaire. 
    //
    //Future<UserDataExportResponse> safetyExportMyData() async
    test('test safetyExportMyData', () async {
      // TODO
    });

  });
}
