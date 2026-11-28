# NOTES F1 — Feature `auth` (Onboarding animé, Inscription 18+, Connexion, OTP Email)

## Ce qui est implémenté

### Couche Domaine (`lib/features/auth/domain/`)
- `entities/auth_onboarding_selection.dart` : sélection initiale du mode relationnel (`InitialRelationshipChoice.seriousDating` -> `DATING`, `lastingFriendship` -> `FRIENDSHIP`) et de l'option spirituelle (`faithQuestionsEnabled` -> `WITH_FAITH` / `WITHOUT_FAITH`).
- `entities/auth_user.dart`, `entities/auth_session.dart`, `entities/registration_pending.dart` : entités pures sans dépendance Flutter, Dio ni `oanyeh_api`.
- `entities/age_policy.dart` : politique 18+ en UTC (`AgePolicy.calculateAgeUtc`, `AgePolicy.isAdult`, parsing strict `JJ/MM/AAAA` / `YYYY-MM-DD`).
- `entities/auth_input_validators.dart` : validateurs purs (email, téléphone international E.164 optionnel, code OTP 6 chiffres).
- `repositories/auth_repository.dart` : contrat abstrait d'authentification (email OTP uniquement selon D4).

### Couche Data (`lib/features/auth/data/`)
- `datasources/auth_remote_datasource.dart` : appelle `/api/v1/auth/*` via `OanyehApi.getAuthApi()` et `DioClient.runGuarded` (`VerificationChannel.EMAIL` uniquement pour OTP).
- `mappers/auth_mapper.dart` : mapping DTO OpenAPI (`oanyeh_api`) ↔ entités domaine.
- `repositories/auth_repository_impl.dart` : persistance des tokens JWT via `TokenStorage`, restauration de session (`restoreSession`), révocation (`logout`, `logoutAll`).
- `auth_data_providers.dart` : providers Riverpod (`authRemoteDataSourceProvider`, `authRepositoryProvider`).

### Couche Présentation & i18n (`lib/features/auth/l10n/` & `lib/features/auth/presentation/`)
- `l10n/auth_fr.arb` : 100 % des libellés UI et messages de validation en français (R6).
- `providers/auth_notifier.dart` : `AuthNotifier` + `AuthState` synchronisé avec `authSessionProvider` (`app_router.dart`).
- `pages/welcome_page.dart` : fidèle à `OANYEH_design.png` (Écran 1) — `IntertwinedRings` animés, titre `OANYEH`, slogan, options `"Rencontre sérieuse"`, `"Amitié durable"`, `"Questions de foi (option)"`, boutons `OanyehButton` `"Commencer"` et `"J'ai déjà un compte"`, ainsi que `l10n.appTagline` en pied de page pour compatibilité avec le smoke test F0.
- `pages/register_page.dart` : contrôle visuel immédiat 18+ sur `birthDate` (bandeau rouge bloquant si `< 18` ans, badge positif si `>= 18` ans), téléphone E.164 facultatif sans SMS OTP, acceptation explicite CGU et Politique de confidentialité avec modales de lecture (R4).
- `pages/verify_email_page.dart` : vérification OTP **email uniquement** à 6 chiffres (D4) avec renvoi du code.
- `pages/login_page.dart` : connexion email/mot de passe, mapping `AppFailure`, raccourci vers vérification email sur `403 FORBIDDEN`.
- `auth_routes.dart` : routes `AppRoutes.welcome`, `AppRoutes.register`, `AppRoutes.verifyEmail`, `AppRoutes.login`.
- Aucune importation de `Dio` ni de `oanyeh_api` dans `presentation/`.

### Tests (`test/features/auth/`)
- `auth_notifier_test.dart` : tests unitaires `AgePolicy` et `AuthNotifier` (mock `AuthRepository`).
- `auth_repository_impl_test.dart` : tests unitaires `AuthRepositoryImpl` + `AuthRemoteDataSource` + `AuthMapper` avec `MockDioHttpClientAdapter` et `InMemoryTokenStorage`.
- `auth_widgets_test.dart` : tests widgets `WelcomePage`, `RegisterPage` (18+ & CGU), `VerifyEmailPage` (OTP email D4) et `LoginPage`.

---

## Hypothèses & Points à vérifier

1. **Correctif socle F0 (`oanyeh_api`) vérifié** :
   - Après alignement de `lib/core/api/generated/pubspec.yaml` sur `sdk: '^3.13.0'` (commit `2a4cbc3` sur `main`) et rebase de `feat/flutter-auth`, la compilation CFE de `oanyeh_api` fonctionne normalement et tous les tests passent.

2. **`RegisterRequest.birthDate` généré par `openapi-generator` (corrigé en data)** :
   - `contracts/openapi.yaml` déclare `birthDate` avec `format: date` (`YYYY-MM-DD`), mais `RegisterRequest.toJson()` génère `.toIso8601String()` (`1997-05-14T00:00:00.000Z`).
   - `AuthRemoteDataSource.register` surcharge le champ `'birthDate'` avec `AgePolicy.formatIsoCalendarDate(request.birthDate)` (`YYYY-MM-DD`) avant l'envoi JSON, sans modifier `lib/core/api/generated/`.

3. **Persistance initiale Mode & Foi (`F1` -> `F2`)** :
   - `/api/v1/auth/register` ne prend pas `relationshipMode` ni `faithPreference` (stockés dans `/api/v1/profile/me` en F2). F1 conserve `AuthOnboardingSelection` dans `authNotifierProvider` afin que F2 (`profileSetup`) puisse pré-remplir le profil (et ouvrir le consentement `SENSITIVE_DATA_FAITH_AND_VALUES` si `WITH_FAITH` est choisi).

4. **Résultats des vérifications finales (post-Phase 3)** :
   - `dart run tool/merge_arb.dart` : OK (8 fichiers ARB, 95 clés fusionnées).
   - `flutter gen-l10n` : OK.
   - `flutter analyze --fatal-infos` : `No issues found!`.
   - `flutter test --coverage test/features/auth test/app/oanyeh_app_smoke_test.dart` : 27/27 tests passés (25 tests `test/features/auth`, 2 tests `test/app/oanyeh_app_smoke_test.dart`).
   - Couverture (`coverage/lcov.info`) :
     - `domain/ + presentation/providers/` : `188/188` (**100 %**, seuil >= 80 %).
     - Global `lib/features/auth/` : `845/935` (**90,37 %**, seuil >= 75 %).
