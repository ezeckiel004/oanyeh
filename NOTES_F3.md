# NOTES_F3 — Feature `discovery` (Suggestions quotidiennes & Match mutuel)

## 1. Périmètre livré

- **`lib/features/discovery/l10n/discovery_fr.arb`** : 100 % des libellés UI, états vides, modales, filtres et actions externalisés en français (R6).
- **`lib/features/discovery/domain/`** (Dart pur, zéro dépendance Flutter/Dio/OpenAPI) :
  - `entities/discovery_enums.dart` (`DiscoveryLocationMode`, `DiscoveryDecisionType`, `DiscoveryMatchMode`, `DiscoveryRelationshipMode`, `DiscoveryFaithPreference`, `DiscoveryMatchStatus`)
  - `entities/partner_profile_summary.dart` (`PartnerProfileSummary`)
  - `entities/daily_suggestion.dart` (`DailySuggestion`, `DailySuggestionsPage`, `DiscoveryPagination`)
  - `entities/match_entities.dart` (`SubmitDecisionInput`, `DecisionOutcome`, `MatchItem`, `MatchListPage`, `MutualMatchCelebration`)
  - `entities/discovery_policy.dart` (`DiscoveryPolicy` — bornage rayon D7 `5..500 km`, détection choix de mode compatible sur profil `BOTH`, évaluation de l'épuisement du quota journalier)
  - `repositories/discovery_repository.dart` (`DiscoveryRepository`)
- **`lib/features/discovery/data/`** :
  - `datasources/discovery_remote_datasource.dart` (`DiscoveryRemoteDataSource` via `MatchingApi` généré et `DioClient.runGuarded`)
  - `mappers/discovery_mapper.dart` (`DiscoveryMapper`)
  - `repositories/discovery_repository_impl.dart` (`DiscoveryRepositoryImpl`)
  - `discovery_data_providers.dart` (`discoveryRemoteDataSourceProvider`, `discoveryRepositoryProvider`)
- **`lib/features/discovery/presentation/`** (zéro import `Dio`, `oanyeh_api`, `core/api/generated` ou couche `data/` hors `discovery_data_providers.dart`) :
  - `providers/discovery_notifier.dart` (`DiscoveryNotifier`, `DiscoveryState`, `discoveryNotifierProvider`)
  - `widgets/discovery_quota_header.dart` (`DiscoveryQuotaHeader` — compteur `remainingQuota / dailyLimit` + filtre D7 `COUNTRY` / `RADIUS`)
  - `widgets/suggestion_card.dart` (`SuggestionCard` — fiche profil + actions `"Passer"` et `"Entrer en parcours"`)
  - `widgets/match_mode_choice_dialog.dart` (`MatchModeChoiceDialog` — choix `DATING` / `FRIENDSHIP` si compatible `BOTH`)
  - `widgets/mutual_match_modal.dart` (`MutualMatchModal` — anneaux entrelacés `IntertwinedRings` + redirection vers parcours `F4` ou chat `F6`)
  - `widgets/daily_quota_reached_view.dart` (`DailyQuotaReachedView` — état vide `"Lenteur voulue"`)
  - `widgets/match_card.dart` (`MatchCard` — carte match actif avec accès parcours, chat et unmatch)
  - `widgets/discovery_feedback_banner.dart` (`DiscoveryFeedbackBanner`)
  - `pages/discovery_page.dart` (`DiscoveryPage` sur `/discovery`)
  - `pages/matches_page.dart` (`MatchesPage` sur `/matches` avec dialogue de confirmation unmatch)
  - `discovery_routes.dart` (`discoveryRoutes`)

## 2. Conformité Contrats & Règles (D5, D7, R3, R6)

- **D7 (Localisation)** : filtrage par pays (`COUNTRY`) par défaut, avec bascule optionnelle vers le filtrage par rayon (`RADIUS`, curseur `5..500 km`) et affichage `distanceKm` arrondi uniquement si fourni par le serveur.
- **R3 (Foi optionnelle)** : les profils `WITH_FAITH` et `WITHOUT_FAITH` sont présentés sans blocage avec un badge informatif discret.
- **D5 & F4/F6** : lors d'un match mutuel, `MutualMatchModal` anime `IntertwinedRings` et redirige au choix vers `/journeys/:journeyId` (`F4`) ou `/conversations/:conversationId` (`F6`).
- **Quota & `"Lenteur voulue"`** : compteur explicite `remainingQuota / dailyLimit`, transition vers `DailyQuotaReachedView` (`"Lenteur voulue"`) lorsque le quota est épuisé ou sur réponse serveur `429 DAILY_SUGGESTION_LIMIT_REACHED`.
- **R6 (i18n)** : 100 % des textes UI proviennent d'`AppLocalizations` après fusion via `tool/merge_arb.dart`.

## 3. Vérifications & Couverture

- `dart run tool/merge_arb.dart && flutter gen-l10n` : OK (`Merged 8 ARB file(s) (284 keys) -> lib/l10n/app_fr.arb`).
- `flutter analyze --fatal-infos` : `No issues found!`.
- `flutter test --coverage test/features/discovery` : **21/21 tests passés** (`discovery_policy_and_entities_test.dart`, `discovery_repository_impl_test.dart`, `discovery_notifier_test.dart`, `discovery_widgets_test.dart`).
- Couverture mesurée (`coverage/lcov.info`) :
  - **`domain/` + `presentation/providers/`** : **85.47 %** (`300 / 351` lignes, seuil >= 80 %).
  - **Global feature `discovery`** : **89.58 %** (`1135 / 1267` lignes, seuil >= 75 %).
