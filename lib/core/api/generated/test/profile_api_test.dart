import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for ProfileApi
void main() {
  final instance = OanyehApi().getProfileApi();

  group(ProfileApi, () {
    // Récupère le profil complet de l'utilisateur connecté
    //
    //Future<MyProfileResponse> profileGetMyProfile() async
    test('test profileGetMyProfile', () async {
      // TODO
    });

    // Référentiel des valeurs, intentions et modes disponibles en français
    //
    //Future<ProfileReferenceDataResponse> profileGetReferenceData() async
    test('test profileGetReferenceData', () async {
      // TODO
    });

    // Liste l'état des consentements RGPD de l'utilisateur (R4)
    //
    //Future<ConsentListResponse> profileListConsents() async
    test('test profileListConsents', () async {
      // TODO
    });

    // Accorde ou révoque un consentement explicite (R4)
    //
    //Future<UserConsentView> profileRecordConsent(RecordConsentRequest recordConsentRequest) async
    test('test profileRecordConsent', () async {
      // TODO
    });

    // Crée ou met à jour le profil (exige consentement si WITH_FAITH — R3/R4)
    //
    //Future<MyProfileResponse> profileUpsertMyProfile(UpsertProfileRequest upsertProfileRequest) async
    test('test profileUpsertMyProfile', () async {
      // TODO
    });

  });
}
