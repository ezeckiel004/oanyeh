# NOTES_F2 — Feature `profile` (Profil, Intentions, Valeurs, Consentements RGPD & Foi)

## 1. Périmètre livré

- **`lib/features/profile/l10n/profile_fr.arb`** : 100 % des libellés UI, aides, validations et modales RGPD externalisés en français (R6).
- **`lib/features/profile/domain/`** (Dart pur, zéro dépendance Flutter/Dio/OpenAPI) :
  - `entities/profile_enums.dart` (`ProfileGender`, `ProfileRelationshipMode`, `ProfileFaithPreference`, `ProfileConsentType`)
  - `entities/reference_item.dart` (`ProfileReferenceItem`, `ProfileReferenceData`)
  - `entities/user_profile.dart` (`UserProfile`)
  - `entities/upsert_profile_input.dart` (`UpsertProfileInput`)
  - `entities/user_consent.dart` (`UserConsent`, `RecordConsentInput`)
  - `entities/profile_policy.dart` (`ProfilePolicy`, `ProfileValidationIssue` — validations longueur/plages/coordonnées D7, règles R3/R4 de consentement foi et bascule automatique en `WITHOUT_FAITH` lors de la révocation)
  - `repositories/profile_repository.dart` (`ProfileRepository`)
- **`lib/features/profile/data/`** :
  - `datasources/profile_remote_datasource.dart` (`ProfileRemoteDataSource` via `ProfileApi` généré et `DioClient.runGuarded`, gestion `404` sur `/profile/me` lors du setup initial)
  - `mappers/profile_mapper.dart` (`ProfileMapper`)
  - `repositories/profile_repository_impl.dart` (`ProfileRepositoryImpl`)
  - `profile_data_providers.dart` (`profileRemoteDataSourceProvider`, `profileRepositoryProvider`)
- **`lib/features/profile/presentation/`** (zéro import `Dio`, `oanyeh_api`, `core/api/generated` ou couche `data/` hors `profile_data_providers.dart`) :
  - `providers/profile_notifier.dart` (`ProfileNotifier`, `ProfileState`, `profileNotifierProvider`)
  - `widgets/faith_consent_dialog.dart` (`showFaithConsentDialog`, `showFaithConsentRevokeDialog`)
  - `widgets/profile_chip_selector.dart` (`ProfileChipSelector`)
  - `widgets/profile_feedback_banner.dart` (`ProfileFeedbackBanner`)
  - `widgets/profile_section_card.dart` (`ProfileSectionCard`)
  - `pages/profile_page.dart` (`ProfilePage` pour `/profile/setup` et `/profile`)
  - `pages/consents_page.dart` (`ConsentsPage` pour `/profile/consents`)
  - `profile_routes.dart` (`profileRoutes`)

## 2. Conformité R3, R4, R6 & D7

- **R3 & R4 (Option foi & consentement explicite)** :
  - Activer `WITH_FAITH` sans consentement actif `SENSITIVE_DATA_FAITH_AND_VALUES` ouvre `showFaithConsentDialog` avant toute soumission (`ProfilePage` + garde de secours à l'enregistrement).
  - La révocation de `SENSITIVE_DATA_FAITH_AND_VALUES` (sur `/profile/consents`) affiche une confirmation dédiée puis une bannière informative explicite indiquant que le profil repasse en `WITHOUT_FAITH` tout en conservant un accès complet à OANYEH.
- **D7 (Localisation)** :
  - Filtrage par pays (`countryCode`, défaut `FR`) + ville facultative par défaut.
  - Option activable pour le rayon géographique (`searchRadiusKm` 5..500 km) et les coordonnées GPS optionnelles (`latitude` / `longitude` validées par paire et bornées).
- **R6 (i18n)** :
  - Tous les textes visibles proviennent d'`AppLocalizations` généré après fusion via `tool/merge_arb.dart`.

## 3. Vérifications & Couverture

- `dart run tool/merge_arb.dart && flutter gen-l10n` : OK (`Merged 8 ARB file(s) (206 keys) -> lib/l10n/app_fr.arb`).
- `flutter analyze --fatal-infos` : `No issues found!`.
- `flutter test --coverage test/features/profile` : 22/22 tests passés (`profile_policy_and_entities_test.dart`, `profile_repository_impl_test.dart`, `profile_notifier_test.dart`, `profile_widgets_test.dart`).
- `flutter test` (suite complète du dépôt) : 57/57 tests passés.
- Couverture mesurée (`coverage/lcov.info`) :
  - `domain/ + presentation/providers/` : **279 / 299 lignes (93,31 %)** — seuil >= 80 %.
  - Global `lib/features/profile/` : **1217 / 1307 lignes (93,11 %)** — seuil >= 75 %.
