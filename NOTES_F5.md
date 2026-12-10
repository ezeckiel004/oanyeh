# NOTES F5 — Feature `revelation` (Cartes 3D retournées, Anneau animé, Chips & Résumé R5/D3)

## 1. Architecture & Périmètre
Implémentation stricte en couches feature-first sous `lib/features/revelation/` :
- **`domain/`** (Dart pur, zéro dépendance Flutter/Dio/Socket.IO/OpenAPI) :
  - `entities/revelation_enums.dart` (`RevelationQuestionCategory`, `RevelationSummaryStatus`, `RevelationSummarySource`, `RevelationJourneyStatus`)
  - `entities/revelation_entities.dart` (`RevealedAnswer`, `RevealedQuestionPair`, `TierRevelation`, `TierSummary`, `RevelationParticipants`)
  - `entities/revelation_realtime_event.dart` (`SummaryReadyRealtimeEvent`, `RevelationStatusChangedRealtimeEvent`)
  - `entities/revelation_policy.dart` (bornage `convergencePercentage` `0..100`, règles R2 d'accès au palier suivant, détection fin de parcours palier 5, normalisation d'affichage des réponses)
  - `repositories/revelation_repository.dart` (contrat abstrait REST + temps réel)
- **`data/`** :
  - `datasources/revelation_remote_datasource.dart` (`AnswersApi.answersGetTierRevelation`, `SummaryApi.summaryGetTierSummary`, et chargement opportuniste de `JourneyApi` / `ProfileApi` via `DioClient.runGuarded`)
  - `datasources/revelation_realtime_datasource.dart` (`SocketClient` `/realtime` pour `journey.subscribe`, `journey.unsubscribe`, `journey.summary_ready`, `journey.status_changed`)
  - `mappers/revelation_mapper.dart` (mapping OpenAPI DTO ↔ Domaine avec tri par `orderIndex` + parseurs WebSocket défensifs)
  - `repositories/revelation_repository_impl.dart`
  - `revelation_data_providers.dart`
- **`presentation/`** (zéro import `Dio`, `oanyeh_api` ou `socket_io_client`) :
  - `providers/revelation_notifier.dart` (`AutoDisposeNotifier` `RevelationNotifier` + `RevelationState` avec garde de génération `_loadGeneration`, file de rafraîchissement `_queuedSummaryRefresh` contre les courses WS/polling, isolation d'état au changement de `journeyId`/`tierNumber`, gestion `403 TIER_NOT_REVEALED`, transition `PENDING -> READY` via WS `journey.summary_ready` et polling doux de secours, gestion `FAILED`)
  - `widgets/revelation_answer_card.dart` (cartes crème `#F7EEE6` vs bordeaux `#800020` avec retournement 3D décalé `Matrix4` + retournement interactif au toucher)
  - `widgets/convergence_ring_card.dart` (anneau doré `#D8B16A` animé `0 -> convergencePercentage%` systématiquement affiché dès `status == READY`, titre chaleureux, texte descriptif non moralisateur R5, états `PENDING` et `FAILED` avec bouton `Actualiser`)
  - `widgets/explore_topics_section.dart` (chips `"À EXPLORER ENSEMBLE"` et amorces de conversation)
  - `pages/revelation_page.dart` (écran fidèle à `OANYEH_design.png` Écran 3 : dégradé `#800020 -> #3B0A14`, titre `"VOS RÉPONSES SONT RÉVÉLÉES"`, bouton `"Passer au palier X"` / état parcours terminé au palier 5, écran `403 TIER_NOT_REVEALED`)
  - `revelation_routes.dart` (`AppRoutes.revelation`)
- **`l10n/`** :
  - `revelation_fr.arb` (100 % des libellés UI externalisés en français — **R6**).

## 2. Conformité R1–R7 & D3
- **R1 (Révélation différée)** : tout `403 TIER_NOT_REVEALED` (sur `/revelation` comme sur `/summary` ou lors d'un rafraîchissement) bascule immédiatement vers `RevelationLoadStatus.notRevealed` en purgeant toute donnée de révélation et propose un retour direct vers `AppRoutes.journeyTierPath(journeyId, tierNumber)`.
- **R2 (Déblocage à deux)** : le bouton `"Passer au palier X"` n'est actif que si `nextTierUnlocked == true` (et que le parcours n'est pas clôturé) et redirige vers `AppRoutes.journeyTierPath(journeyId, nextTierNumber)`. Au palier 5 complété, un récapitulatif de fin de parcours redirige vers `AppRoutes.journeyPath(journeyId)`.
- **D3 & R5 (Indice thématique sans verdict moral)** : `ConvergenceRingCard` affiche systématiquement l'anneau doré animé `0 -> convergencePercentage%` lorsque `status == READY` comme indice thématique de points communs, accompagné d'un titre et d'un texte descriptif non moralisateurs.
- **R6 & R7** : 100 % des textes UI en français dans `revelation_fr.arb`, zéro PII journalisée.

## 3. Choix techniques & Points d'attention
- `RevelationPage` expose `animateAmbient` et `enableSummaryPolling` (`true` par défaut) pour des tests widget déterministes sans timer infini sous `pumpAndSettle()`.
- `_attachRealtime` conserve l'abonnement existant lorsqu'on change uniquement de palier sur un même `journeyId`, évitant toute ré-inscription superflue et garantissant la réactivité sur changement de palier.
- Les noms des participants (`Sarah` / `David`) sont chargés de manière opportuniste (`getParticipants`) avec repli gracieux sur `"Vous"` / `"Partenaire"` si indisponibles.
