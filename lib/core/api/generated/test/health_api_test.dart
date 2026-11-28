import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for HealthApi
void main() {
  final instance = OanyehApi().getHealthApi();

  group(HealthApi, () {
    // Vérification de santé de l'API, PostgreSQL et Redis
    //
    //Future<HealthResponse> healthGetStatus() async
    test('test healthGetStatus', () async {
      // TODO
    });

  });
}
