# NOTES F4 — Feature `journey` (Chemin des paliers, Questions, Attente partenaire)

## 1. Architecture & Périmètre
Implémentation stricte en couches feature-first sous `lib/features/journey/` :
- **`domain/`** (Dart pur, zéro dépendance Flutter/Dio/Socket.IO/OpenAPI) :
  - `entities/journey_enums.dart` (`JourneyMode`, `JourneyFaithMode`, `JourneyStatus`, `TierStatus`, `QuestionCategory`, `JourneyQuestionType`, `JourneySummaryStatus`)
  - `entities/journey_entities.dart` (`JourneyDetail`, `JourneyTierBadge`, `TierDetail`, `TierQuestion`, `QuestionOption`, `MyQuestionAnswer`, `SubmitAnswerInput`, `SubmitAnswerOutcome`, `JourneyMyIdentity`, `JourneyPartnerSummary`, `JourneyListItem`, `JourneyListPage`, `JourneyPagination`)
  - `entities/journey_realtime_event.dart` (`PartnerAnsweredRealtimeEvent`, `TierRevealedRealtimeEvent`, `JourneyStatusChangedRealtimeEvent`)
  - `entities/journey_policy.dart` (validation `questionType`, longueur max `600`, recherche première question non répondue, tri/bornage des paliers)
  - `repositories/journey_repository.dart` (contrat abstrait REST + temps réel)
- **`data/`** :
  - `datasources/journey_remote_datasource.dart` (`JourneyApi`, `AnswersApi`, `ProfileApi` via `DioClient.runGuarded`)
  - `datasources/journey_realtime_datasource.dart` (`SocketClient` `/realtime` pour `journey.subscribe`, `journey.unsubscribe`, `journey.partner_answered`, `journey.tier_revealed`, `journey.status_changed`)
  - `mappers/journey_mapper.dart` (mapping OpenAPI DTO ↔ Domaine + parseurs WebSocket défensifs)
  - `repositories/journey_repository_impl.dart`
  - `journey_data_providers.dart`
- **`presentation/`** (zéro import `Dio`, `oanyeh_api` ou `SocketClient`) :
  - `providers/journey_notifier.dart` (`JourneyNotifier` + `JourneyState` avec garde de génération, gestion `403 TIER_LOCKED`, redirection `pendingRevelationTier`, écoute WebSocket)
  - `widgets/journey_duo_header.dart` (en-tête retour, compteur `Palier X sur Y`, avatars duo superposés)
  - `widgets/tier_progress_path.dart` (chemin animé des 5 paliers : remplissage bordeaux, respiration sur nœud actif, cadenas sur `LOCKED`)
  - `widgets/question_option_tile.dart` (micro-interaction pression + remplissage rubis `#9B111E`)
  - `widgets/journey_question_card.dart` (carte Serif, catégorie, stepper, note facultative / texte libre selon `questionType`)
  - `widgets/partner_waiting_banner.dart` (bandeau bas à vague douce `LoadingDots` mis à jour via `journey.partner_answered`)
  - `widgets/journey_feedback_banner.dart`
  - `pages/journey_page.dart`
  - `journey_routes.dart` (`AppRoutes.journey` et `AppRoutes.journeyTier`)
- **`l10n/`** :
  - `journey_fr.arb` (100 % des libellés UI externalisés en français — **R6**).

## 2. Conformité R1–R7
- **R1 (Révélation différée)** : aucune entité, aucun mapper et aucun widget F4 n'expose ou ne lit de réponse partenaire (`partnerAnswer`). `PartnerWaitingBanner` et `journey.partner_answered` n'utilisent que les compteurs numériques (`partnerAnsweredCount / totalQuestions`).
- **R2 (Déblocage séquentiel à deux)** : les paliers `LOCKED` affichent un cadenas et `selectTier` / `loadJourney` gèrent proprement `403 TIER_LOCKED` sans casser l'écran actif.
- **R5 / R6 / R7** : textes UI 100 % français dans `journey_fr.arb`, aucun secret ni PII journalisés.
- **Redirection F5** : `justRevealed == true` ou réception WS `journey.tier_revealed` déclenche une navigation automatique vers `AppRoutes.revelationPath(journeyId, tierNumber)`.

## 3. Choix techniques & Points d'attention pour l'intégration
- `JourneyPage` expose un paramètre `animateAmbient` (`true` par défaut) permettant de désactiver les animations infinies (`LoadingDots`, halo respirant) dans les tests widget utilisant `pumpAndSettle()`.
- `QuestionCategory.coreValues` représente la valeur API `VALUES` (le nom `values` étant réservé sur les `enum` Dart).
- L'identité de l'utilisateur courant (`myIdentity`) est chargée de façon opportuniste via `GET /api/v1/profile/me` avec repli gracieux sur `"Vous"` (`V`, y compris si `displayName` est blanc) en cas d'indisponibilité.
- Changement de parcours (`loadJourney` sur un autre `journeyId`) réinitialise l'état précédent et démonte l'abonnement WS antérieur, tandis qu'une erreur de rafraîchissement sur le même parcours reste affichée en bannière avec action de relance.
- `JourneyRealtimeDataSource._attachHandlers` n'attache les listeners que lorsque `socketClient.status != SocketConnectionStatus.disconnected`.
