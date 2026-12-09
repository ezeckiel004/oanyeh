# NOTES_F6 — Feature `chat` (Conversations & Messagerie Temps Réel)

## Périmètre implémenté
- **Couche `domain/`** (Dart pur, zéro dépendance Flutter/Dio/Socket.IO/OpenAPI) :
  - `lib/features/chat/domain/entities/chat_enums.dart`
  - `lib/features/chat/domain/entities/chat_partner_summary.dart`
  - `lib/features/chat/domain/entities/chat_message.dart`
  - `lib/features/chat/domain/entities/conversation_item.dart`
  - `lib/features/chat/domain/entities/chat_realtime_events.dart`
  - `lib/features/chat/domain/entities/chat_policy.dart` (validation `1..2000` caractères, fusion idempotente par `messageId` et `clientMessageId`, tri chronologique, propagation des accusés de lecture, résolution `isOwnMessage`)
  - `lib/features/chat/domain/repositories/chat_repository.dart`
  - `lib/features/chat/domain/repositories/chat_realtime_repository.dart`
- **Couche `data/`** :
  - `lib/features/chat/data/datasources/chat_remote_datasource.dart` (`ChatApi`, `/api/v1/conversations*`, résolution `userId` via `/api/v1/auth/me` avec repli sûr sur le claim `sub` du JWT sans journalisation)
  - `lib/features/chat/data/datasources/chat_realtime_datasource.dart` (wrapper sur `SocketClient` `/realtime` : `chat.join_conversation`, `chat.leave_conversation`, `chat.send_message`, `chat.typing`, `chat.mark_read`, réception `system.connected`, `system.error`, `chat.message_created`, `chat.messages_read`, `chat.typing`, `journey.status_changed`, `matching.match_created`)
  - `lib/features/chat/data/mappers/chat_mapper.dart`
  - `lib/features/chat/data/repositories/chat_repository_impl.dart`
  - `lib/features/chat/data/repositories/chat_realtime_repository_impl.dart`
  - `lib/features/chat/data/chat_data_providers.dart`
- **Couche `presentation/`** (zéro import `Dio` ni `oanyeh_api`) :
  - `lib/features/chat/presentation/providers/chat_notifier.dart` (`ChatNotifier`, pagination liste & curseur ascendante, insertion optimiste & idempotente par `clientMessageId`, repli REST `POST /messages` lorsque `SocketClient` est déconnecté ou expire, gestion `isReadOnly`, indicateur de frappe, accusé de lecture)
  - `lib/features/chat/presentation/pages/conversations_page.dart` (`/conversations`)
  - `lib/features/chat/presentation/pages/chat_thread_page.dart` (`/conversations/:conversationId`)
  - `lib/features/chat/presentation/widgets/conversation_tile.dart`
  - `lib/features/chat/presentation/widgets/message_bubble.dart`
  - `lib/features/chat/presentation/widgets/chat_composer_bar.dart`
  - `lib/features/chat/presentation/chat_routes.dart`
- **Localisation (`R6`)** :
  - `lib/features/chat/l10n/chat_fr.arb` (100 % des libellés en français, préfixés `chat*`)

## Conformité R1–R7
- **R1** : Le module chat ne manipule que des messages et résumés publics partenaires (`PublicPartnerProfileSummary`) ; aucune donnée de réponse parcours n'est exposée.
- **R6** : Tous les textes utilisateur sont externalisés dans `lib/features/chat/l10n/chat_fr.arb` et fusionnés via `tool/merge_arb.dart`.
- **R7** : Aucun secret, token JWT, email ou contenu de message (`body`) n'est journalisé ; le token Socket.IO reste transmis uniquement via `SocketClient` (`socket.handshake.auth.token`).

## Corrections Phase 3
- Bouton « Signaler » (`chat_thread_page.dart`) : cible `CHAT_MESSAGE` avec le dernier `messageId` partenaire (`ChatPolicy.latestPartnerMessage`), ou repli `PROFILE` sans `contextId` si aucun message partenaire n'est présent, via `context.push(target)`.
- Purge à la déconnexion (`chat_remote_datasource.dart`, `chat_notifier.dart`) : invalidation automatique de `_cachedUserId` lorsque le jeton d'accès change ou est effacé, et écoute de `authSessionProvider` pour déconnecter le socket temps réel, purger le cache utilisateur et réinitialiser `ChatState`.
- Robustesse UI/pagination : bouton d'envoi désactivé pendant `isSending` (`ChatComposerBar`), bannière d'erreur `threadFailure` affichée même sur fil non vide avec garde anti-boucle dans `_onScroll`, rafraîchissement silencieux de la liste des conversations à l'ouverture d'un fil absent du cache en préservant `unreadCount = 0`.

## Tests

- `test/features/chat/chat_policy_and_entities_test.dart`
- `test/features/chat/chat_repository_and_realtime_test.dart`
- `test/features/chat/chat_notifier_test.dart`
- `test/features/chat/chat_widgets_test.dart`
