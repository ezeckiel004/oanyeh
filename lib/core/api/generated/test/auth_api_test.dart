import 'package:test/test.dart';
import 'package:oanyeh_api/oanyeh_api.dart';


/// tests for AuthApi
void main() {
  final instance = OanyehApi().getAuthApi();

  group(AuthApi, () {
    // Retourne les informations du compte authentifié
    //
    //Future<AuthUserView> authGetMe() async
    test('test authGetMe', () async {
      // TODO
    });

    // Connexion par email et mot de passe
    //
    //Future<AuthTokensResponse> authLogin(LoginRequest loginRequest) async
    test('test authLogin', () async {
      // TODO
    });

    // Révoque la session courante (famille du refresh token)
    //
    //Future authLogout(RefreshTokenRequest refreshTokenRequest) async
    test('test authLogout', () async {
      // TODO
    });

    // Révoque toutes les sessions actives de l'utilisateur
    //
    //Future authLogoutAll() async
    test('test authLogoutAll', () async {
      // TODO
    });

    // Renouvellement avec rotation stricte du refresh token
    //
    //Future<AuthTokensResponse> authRefresh(RefreshTokenRequest refreshTokenRequest) async
    test('test authRefresh', () async {
      // TODO
    });

    // Inscription d'un nouvel utilisateur (18+ obligatoire — R4)
    //
    //Future<RegisterResponse> authRegister(RegisterRequest registerRequest) async
    test('test authRegister', () async {
      // TODO
    });

    // Renvoie le code OTP de vérification par email (D4)
    //
    //Future authResendVerification(ResendVerificationRequest resendVerificationRequest) async
    test('test authResendVerification', () async {
      // TODO
    });

    // Vérifie le code OTP email obligatoire et active le compte (D4)
    //
    //Future<AuthTokensResponse> authVerifyContact(VerifyContactRequest verifyContactRequest) async
    test('test authVerifyContact', () async {
      // TODO
    });

  });
}
