# NOTES_F7 — Feature `safety` (Signalement, Blocage, Export RGPD & Suppression de Compte)

## 1. Résumé de l'implémentation

Feature `safety` implémentée selon l'architecture feature-first (`domain/`, `data/`, `presentation/`, `l10n/`) dans le périmètre exclusif `lib/features/safety/**` et `test/features/safety/**`.

### Couche Domaine (`lib/features/safety/domain/`)
- **Entités pures** (`blocked_user.dart`, `report_entities.dart`, `delete_account_input.dart`, `user_data_export.dart`, `safety_enums.dart`) : sans aucune dépendance à Flutter, Dio ou `oanyeh_api`.
- **`SafetyPolicy`** (`safety_policy.dart`) : validation pure des UUID (`reportedUserId`, `contextId`), de la longueur maximale des détails de signalement (`1000` caractères), du mot de passe courant et de la confirmation stricte `"SUPPRIMER"`.
- **`UserDataExport.toPrettyJson()`** : sérialisation JSON locale contenant exclusivement les données propres à l'utilisateur (`account`, `profile`, `consents`, `ownAnswers`, `ownMessages` — **R1 & R4**, aucune donnée partenaire).
- **`SafetyRepository`** (`safety_repository.dart`) : contrat abstrait pour blocages, signalements, export RGPD et suppression de compte.

### Couche Data (`lib/features/safety/data/`)
- **`SafetyRemoteDataSource`** (`safety_remote_datasource.dart`) : consomme exclusivement `SafetyApi` et `BlocksApi` via `oanyehApiProvider` et `DioClient.runGuarded`.
- **`SafetyMapper`** (`safety_mapper.dart`) : mapping complet des DTOs et enums OpenAPI (`ReportContextType`, `ReportReason`, `ReportStatus`, `BlockItemView`, `CreateReportRequest`, `ReportCreatedResponse`, `UserDataExportResponse`, `DeleteAccountRequest`).
- **`SafetyRepositoryImpl`** (`safety_repository_impl.dart`) :
  - `deleteMyAccount` appelle `POST /api/v1/safety/account/delete` puis purge immédiatement les jetons locaux via `TokenStorage.clear()`.
  - Note contrat : dans `lib/core/storage/secure_token_storage.dart`, la méthode de purge s'appelle `TokenStorage.clear()` (utilisée à la place de `clearTokens` mentionné dans la fiche).
  - Note contrat : dans le client OpenAPI généré (`UserDataExportResponse`), `profile` est typé non-nullable malgré `nullable: true` dans `openapi.yaml` ; côté domaine `UserDataExport.profile` reste typé `ExportedProfile?`.
- **`safety_data_providers.dart`** : expose `safetyRemoteDataSourceProvider` et `safetyRepositoryProvider`.

### Couche Présentation (`lib/features/safety/presentation/`)
- **Isolation** : aucune importation de `dio`, `oanyeh_api`, `datasources/`, `mappers/` ou `repositories/`.
- **`SafetyNotifier`** (`safety_notifier.dart`) : gère les blocages (`loadBlockedUsers`, `blockUser`, `unblockUser`), les signalements (`submitReport`), l'export RGPD (`exportMyData`) et la suppression définitive du compte (`deleteAccount`, qui met `authSessionProvider` à `false` après purge des tokens).
- **Écrans & widgets** :
  - `SafetyPage` (`/safety`) : hub Sécurité & RGPD avec accès rapide au signalement, aux blocages, aux consentements RGPD (`/profile/consents`), à la suppression de compte, et carte d'export RGPD (`SafetyExportCard`) avec résumé, avis R1, aperçu JSON local et copie presse-papiers.
  - `BlockedUsersPage` (`/safety/blocked`) : liste des utilisateurs bloqués (`GET /api/v1/blocks`) avec confirmation de déblocage (`DELETE /api/v1/blocks/{blockedUserId}`) précisant que les anciens matchs ne sont pas réactivés automatiquement.
  - `ReportPage` (`/safety/report`) : formulaire de signalement (`POST /api/v1/safety/reports`) avec pré-remplissage optionnel (`ReportTargetArgs` ou query params), sélection du contexte (`PROFILE`, `CHAT_MESSAGE`, `JOURNEY_ANSWER`), motif (`HARASSMENT`, `INAPPROPRIATE_CONTENT`, `UNDERAGE_SUSPECTED`, `SPAM_SCAM`, `HATE_SPEECH`, `OTHER`), détails (1 000 max), et case `"Bloquer également cette personne"` (activée par défaut).
  - `DeleteAccountPage` (`/safety/delete-account`) : double confirmation (`"SUPPRIMER"` + mot de passe actuel), gestion dédiée de l'erreur `401 UNAUTHORIZED` (mot de passe incorrect), purge de session locale et redirection vers `/login`.
- **Routes (`safety_routes.dart`)** : enregistre `AppRoutes.safety`, `AppRoutes.blockedUsers`, `AppRoutes.report`, `AppRoutes.deleteAccount`.
- **i18n (R6)** : 100 % des textes utilisateur en français dans `lib/features/safety/l10n/safety_fr.arb` (clés préfixées `safety*`, sans collision).

## 2. Tests & Couverture

- `test/features/safety/safety_policy_and_entities_test.dart`
- `test/features/safety/safety_repository_impl_test.dart`
- `test/features/safety/safety_notifier_test.dart`
- `test/features/safety/safety_widgets_test.dart`

Commandes de validation exécutées :
- `dart run tool/merge_arb.dart` (8 fichiers ARB fusionnés, 308 clés)
- `flutter gen-l10n` (succès)
- `flutter analyze --fatal-infos` (`No issues found!`)
- `flutter test --coverage test/features/safety` (`25/25` tests réussis)

Couverture LCOV (`coverage/lcov.info`) :
- `domain/` + `presentation/providers/` : **82.37 %** (271 / 329 lignes — seuil >= 80 %)
- Global feature `safety` : **93.29 %** (1057 / 1133 lignes — seuil >= 75 %)

## 3. Correctifs Phase 3

1. **Isolation des erreurs et états transitoires entre écrans** :
   - `SafetyState` isole désormais les erreurs par flux (`blockedUsersFailure`, `reportFailure`, `exportFailure`, `deleteFailure`) au lieu d'un champ `failure` partagé.
   - `SafetyNotifier.clearFeedback()` réinitialise toutes les erreurs scopées, `lastCreatedReport`, `feedback` et `accountDeleted = false`.
   - `SafetyPage` réinitialise l'état transitoire avant et après navigation (`await context.push(...)`), et `ReportPage` / `DeleteAccountPage` appellent `clearFeedback()` à l'initialisation.
2. **`contextId` masqué en mode `PROFILE`** :
   - `ReportPage` vide `_contextIdController` lors du passage sur `PROFILE` et force `contextId: null` dans `_submit()` dès que `_contextType == ReportContextTypeOption.profile`.
