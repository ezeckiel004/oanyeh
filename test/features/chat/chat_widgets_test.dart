import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/features/chat/data/chat_data_providers.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_enums.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_message.dart';
import 'package:oanyeh/features/chat/domain/entities/chat_realtime_events.dart';
import 'package:oanyeh/features/chat/domain/entities/conversation_item.dart';
import 'package:oanyeh/features/chat/presentation/chat_routes.dart';
import 'package:oanyeh/features/chat/presentation/pages/chat_thread_page.dart';
import 'package:oanyeh/features/chat/presentation/pages/conversations_page.dart';
import 'package:oanyeh/features/chat/presentation/providers/chat_notifier.dart';
import 'package:oanyeh/features/chat/presentation/widgets/chat_composer_bar.dart';
import 'package:oanyeh/features/chat/presentation/widgets/message_bubble.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

import 'chat_notifier_test.dart';
import 'chat_policy_and_entities_test.dart';

Widget _buildChatTestApp({
  required ProviderContainer container,
  String initialLocation = AppRoutes.conversations,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      ...chatRoutes,
      GoRoute(
        path: AppRoutes.discovery,
        builder: (_, _) => const Scaffold(body: Text('DISCOVERY_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.matches,
        builder: (_, _) => const Scaffold(body: Text('MATCHES_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.safety,
        builder: (_, _) => const Scaffold(body: Text('SAFETY_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.report,
        builder: (BuildContext context, GoRouterState state) => Scaffold(
          appBar: AppBar(
            leading: IconButton(
              key: const Key('test_report_back'),
              onPressed: () => context.pop(),
              icon: const Icon(Icons.arrow_back),
            ),
            title: const Text('Report'),
          ),
          body: Text(
            'REPORT_TARGET:${state.uri.queryParameters['reportedUserId']}:'
            '${state.uri.queryParameters['contextType']}:'
            '${state.uri.queryParameters['contextId'] ?? ''}',
          ),
        ),
      ),
    ],
  );

  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp.router(
      theme: OanyehTheme.light,
      locale: const Locale('fr'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    ),
  );
}

void main() {
  group('ConversationsPage & ChatThreadPage widgets', () {
    testWidgets(
      'ConversationsPage renders unread badge, read-only badge, last message preview, load more, and opens thread',
      (WidgetTester tester) async {
        final fakeRepo = FakeChatRepository()
          ..conversationsPage1 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(
                conversationId: 'conv-1',
                unreadCount: 4,
                partnerName: 'Sarah',
                lastMessage: makeMessage(
                  messageId: 'm-1',
                  senderId: 'partner-1',
                  body: 'On se parle ce soir ?',
                  createdAt: DateTime.utc(2026, 11, 28, 12, 0),
                ),
              ),
              makeConversation(
                conversationId: 'conv-2',
                partnerId: 'partner-2',
                partnerName: 'David',
                isReadOnly: true,
                unreadCount: 0,
                lastMessage: makeMessage(
                  messageId: 'm-2',
                  conversationId: 'conv-2',
                  senderId: 'user-me',
                  body: 'À bientôt',
                  createdAt: DateTime.utc(2026, 11, 28, 11, 0),
                ),
              ),
            ],
            pagination: const ChatPagePagination(
              page: 1,
              limit: 2,
              total: 3,
              totalPages: 2,
            ),
          )
          ..conversationsPage2 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(
                conversationId: 'conv-3',
                partnerId: 'partner-3',
                partnerName: 'Luc',
                lastMessage: null,
              ),
            ],
            pagination: const ChatPagePagination(
              page: 2,
              limit: 2,
              total: 3,
              totalPages: 2,
            ),
          )
          ..initialMessagesPage = MessageCursorPage(
            items: <ChatMessage>[
              makeMessage(
                messageId: 'm-1',
                senderId: 'partner-1',
                body: 'On se parle ce soir ?',
                createdAt: DateTime.utc(2026, 11, 28, 12, 0),
              ),
            ],
            hasMore: false,
          );
        final fakeRealtime = FakeChatRealtimeRepository()
          ..setStatus(ChatConnectionStatus.connected);

        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(_buildChatTestApp(container: container));
        await tester.pumpAndSettle();

        expect(find.text('Discussions'), findsOneWidget);
        expect(find.text('Sarah'), findsOneWidget);
        expect(find.text('On se parle ce soir ?'), findsOneWidget);
        expect(find.text('4'), findsOneWidget);
        expect(
          find.byKey(const Key('conversation_unread_conv-1')),
          findsOneWidget,
        );

        expect(find.text('David'), findsOneWidget);
        expect(find.text('Vous : À bientôt'), findsOneWidget);
        expect(find.text('Lecture seule'), findsOneWidget);

        // Load more conversations
        await tester.ensureVisible(
          find.byKey(ConversationsPage.loadMoreButtonKey),
        );
        await tester.tap(find.byKey(ConversationsPage.loadMoreButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Luc'), findsOneWidget);
        expect(
          find.text('Nouveau match — lancez la conversation'),
          findsOneWidget,
        );

        // Tap Sarah conversation -> navigates to ChatThreadPage
        await tester.ensureVisible(
          find.byKey(const Key('conversation_tile_conv-1')),
        );
        await tester.tap(find.byKey(const Key('conversation_tile_conv-1')));
        await tester.pumpAndSettle();

        expect(find.text('En ligne'), findsOneWidget);
        expect(find.text('On se parle ce soir ?'), findsOneWidget);
      },
    );

    testWidgets(
      'ConversationsPage handles error retry and empty state navigation',
      (WidgetTester tester) async {
        final fakeRepo = FakeChatRepository()
          ..nextConversationsError = const AppFailure.network();
        final fakeRealtime = FakeChatRealtimeRepository();

        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(_buildChatTestApp(container: container));
        await tester.pumpAndSettle();

        expect(
          find.text('Impossible de charger vos discussions'),
          findsOneWidget,
        );

        fakeRepo.nextConversationsError = null;
        await tester.tap(find.byKey(ConversationsPage.retryButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Aucune discussion pour le moment'), findsOneWidget);
        await tester.tap(find.byKey(ConversationsPage.emptyDiscoverButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('DISCOVERY_TARGET'), findsOneWidget);
      },
    );

    testWidgets(
      'ChatThreadPage renders bubbles, typing indicator, ascending cursor load older, sends message and navigates back',
      (WidgetTester tester) async {
        var idSeq = 0;
        final fakeRepo = FakeChatRepository()
          ..conversationsPage1 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(conversationId: 'conv-1', partnerName: 'Sarah'),
            ],
            pagination: const ChatPagePagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..initialMessagesPage = MessageCursorPage(
            items: <ChatMessage>[
              makeMessage(
                messageId: 'm-2',
                senderId: 'partner-1',
                body: 'Message récent',
                createdAt: DateTime.utc(2026, 11, 28, 12, 0),
              ),
              makeMessage(
                messageId: 'm-3',
                senderId: 'user-me',
                body: 'Ma réponse',
                createdAt: DateTime.utc(2026, 11, 28, 12, 5),
                readAt: DateTime.utc(2026, 11, 28, 12, 6),
              ),
            ],
            nextCursor: 'cursor-older',
            hasMore: true,
          );
        fakeRepo.messagePagesByCursor['cursor-older'] = MessageCursorPage(
          items: <ChatMessage>[
            makeMessage(
              messageId: 'm-1',
              senderId: 'partner-1',
              body: 'Message plus ancien',
              createdAt: DateTime.utc(2026, 11, 28, 11, 0),
            ),
          ],
          hasMore: false,
        );

        final fakeRealtime = FakeChatRealtimeRepository()
          ..setStatus(ChatConnectionStatus.connected);

        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
            chatClientIdGeneratorProvider.overrideWithValue(
              () => 'widget-cid-${++idSeq}',
            ),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(
          _buildChatTestApp(
            container: container,
            initialLocation: AppRoutes.chatThreadPath('conv-1'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Sarah'), findsOneWidget);
        expect(find.text('Message récent'), findsOneWidget);
        expect(find.text('Ma réponse'), findsOneWidget);
        expect(find.text('Lu'), findsOneWidget);

        // Partner typing indicator appears in realtime
        fakeRealtime.emitServerEvent(
          const ChatTypingRealtimeEvent(
            conversationId: 'conv-1',
            userId: 'partner-1',
            isTyping: true,
          ),
        );
        await tester.pump(Duration.zero);
        await tester.pump();
        expect(find.byKey(ChatThreadPage.typingIndicatorKey), findsOneWidget);
        expect(find.text('Sarah est en train d\'écrire…'), findsOneWidget);

        // Partner stops typing before pumpAndSettle
        fakeRealtime.emitServerEvent(
          const ChatTypingRealtimeEvent(
            conversationId: 'conv-1',
            userId: 'partner-1',
            isTyping: false,
          ),
        );
        await tester.pump(Duration.zero);
        await tester.pump();
        expect(find.byKey(ChatThreadPage.typingIndicatorKey), findsNothing);

        // Load older messages via ascending cursor pagination
        await tester.tap(find.byKey(ChatThreadPage.loadOlderButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('Message plus ancien'), findsOneWidget);

        // Report button pushes /safety/report with latest partner messageId
        await tester.tap(find.byKey(ChatThreadPage.reportButtonKey));
        await tester.pumpAndSettle();
        expect(
          find.text('REPORT_TARGET:partner-1:CHAT_MESSAGE:m-2'),
          findsOneWidget,
        );
        // Pop back to thread cleanly via context.push stack
        await tester.tap(find.byKey(const Key('test_report_back')));
        await tester.pumpAndSettle();
        expect(find.text('Message récent'), findsOneWidget);

        // Send message via composer
        await tester.enterText(
          find.byKey(ChatComposerBar.inputFieldKey),
          'Très belle journée !',
        );
        await tester.pump();
        await tester.tap(find.byKey(ChatComposerBar.sendButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Très belle journée !'), findsOneWidget);
        expect(fakeRealtime.sendMessageCalls, 1);

        // Navigate back to conversations list
        await tester.tap(find.byKey(ChatThreadPage.backButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('Discussions'), findsOneWidget);
      },
    );

    testWidgets(
      'ChatThreadPage handles error retry, offline REST fallback retry, pagination error banner, and PROFILE report fallback',
      (WidgetTester tester) async {
        final fakeRepo = FakeChatRepository()
          ..conversationsPage1 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(conversationId: 'conv-1', partnerName: 'Sarah'),
            ],
            pagination: const ChatPagePagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..nextMessagesError = const AppFailure.network();
        final fakeRealtime = FakeChatRealtimeRepository();

        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
            chatClientIdGeneratorProvider.overrideWithValue(() => 'retry-cid-1'),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(
          _buildChatTestApp(
            container: container,
            initialLocation: AppRoutes.chatThreadPath('conv-1'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Impossible de charger les messages'), findsOneWidget);
        fakeRepo.nextMessagesError = null;
        fakeRepo.initialMessagesPage = const MessageCursorPage(
          items: <ChatMessage>[],
          hasMore: false,
        );
        await tester.tap(find.byKey(ChatThreadPage.retryLoadButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Mode hors ligne — envoi REST actif'), findsOneWidget);
        expect(find.text('Votre espace de dialogue est ouvert'), findsOneWidget);

        // Report button with no partner messages falls back to PROFILE without contextId
        await tester.tap(find.byKey(ChatThreadPage.reportButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('REPORT_TARGET:partner-1:PROFILE:'), findsOneWidget);
        await tester.tap(find.byKey(const Key('test_report_back')));
        await tester.pumpAndSettle();

        // Fail first REST send, then tap retry on bubble
        fakeRepo.nextSendError = const AppFailure.network();
        await tester.enterText(
          find.byKey(ChatComposerBar.inputFieldKey),
          'Message hors ligne',
        );
        await tester.pump();
        await tester.tap(find.byKey(ChatComposerBar.sendButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Échec d\'envoi'), findsOneWidget);
        expect(find.byKey(const Key('message_retry_retry-cid-1')), findsOneWidget);

        fakeRepo.nextSendError = null;
        await tester.tap(find.byKey(const Key('message_retry_retry-cid-1')));
        await tester.pumpAndSettle();
        expect(find.text('Envoyé'), findsOneWidget);
      },
    );

    testWidgets(
      'ChatComposerBar disables send button while isSending is true and ChatThreadPage shows pagination threadFailure banner',
      (WidgetTester tester) async {
        var isSending = true;
        final controller = TextEditingController(text: 'Bonjour');
        addTearDown(controller.dispose);

        await tester.pumpWidget(
          MaterialApp(
            theme: OanyehTheme.light,
            locale: const Locale('fr'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Scaffold(
                  body: ChatComposerBar(
                    controller: controller,
                    isReadOnly: false,
                    isSending: isSending,
                    onChanged: (_) {},
                    onSend: () {},
                  ),
                );
              },
            ),
          ),
        );

        final disabledBtn = tester.widget<IconButton>(
          find.byKey(ChatComposerBar.sendButtonKey),
        );
        expect(disabledBtn.onPressed, isNull);

        // Verify pagination threadFailure banner appears when messages are non-empty
        final fakeRepo = FakeChatRepository()
          ..conversationsPage1 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(conversationId: 'conv-1', partnerName: 'Sarah'),
            ],
            pagination: const ChatPagePagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..initialMessagesPage = MessageCursorPage(
            items: <ChatMessage>[
              makeMessage(
                messageId: 'm-10',
                senderId: 'partner-1',
                body: 'Premier message',
              ),
            ],
            nextCursor: 'cur-err',
            hasMore: true,
          );
        final fakeRealtime = FakeChatRealtimeRepository();
        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(
          _buildChatTestApp(
            container: container,
            initialLocation: AppRoutes.chatThreadPath('conv-1'),
          ),
        );
        await tester.pumpAndSettle();

        fakeRepo.nextMessagesError = const AppFailure.timeout();
        await tester.tap(find.byKey(ChatThreadPage.loadOlderButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Le serveur met trop de temps à répondre. Veuillez réessayer.',
          ),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'ChatThreadPage enforces isReadOnly by showing banner and disabling input & send button',
      (WidgetTester tester) async {
        final fakeRepo = FakeChatRepository()
          ..conversationsPage1 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(
                conversationId: 'conv-ro',
                isReadOnly: true,
                partnerName: 'David',
              ),
            ],
            pagination: const ChatPagePagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..initialMessagesPage = MessageCursorPage(
            items: <ChatMessage>[
              makeMessage(
                messageId: 'm-1',
                conversationId: 'conv-ro',
                senderId: 'partner-1',
                body: 'Dernier message',
              ),
            ],
            hasMore: false,
          );
        final fakeRealtime = FakeChatRealtimeRepository();

        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(
          _buildChatTestApp(
            container: container,
            initialLocation: AppRoutes.chatThreadPath('conv-ro'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(ChatThreadPage.readOnlyBannerKey), findsOneWidget);
        expect(find.text('Conversation en lecture seule'), findsOneWidget);
        expect(
          find.text('Envoi désactivé (conversation clôturée)'),
          findsOneWidget,
        );

        final textField = tester.widget<TextField>(
          find.byKey(ChatComposerBar.inputFieldKey),
        );
        expect(textField.enabled, isFalse);

        final sendButton = tester.widget<IconButton>(
          find.byKey(ChatComposerBar.sendButtonKey),
        );
        expect(sendButton.onPressed, isNull);
      },
    );

    testWidgets(
      'ChatThreadPage renders AI companion bubble, quick prompt chips, and Pause/Resume toggle',
      (WidgetTester tester) async {
        final fakeRepo = FakeChatRepository()
          ..conversationsPage1 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(
                conversationId: 'conv-ai',
                isReadOnly: false,
                partnerName: 'David',
              ),
            ],
            pagination: const ChatPagePagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..initialMessagesPage = MessageCursorPage(
            items: <ChatMessage>[
              ChatMessage(
                messageId: 'm-ai-0',
                conversationId: 'conv-ai',
                senderId: ChatMessage.aiCompanionSentinelId,
                senderType: MessageSenderType.aiCompanion,
                body: 'Votre espace à deux est ouvert.',
                createdAt: DateTime.utc(2026, 12, 10, 9, 0),
              ),
            ],
            hasMore: false,
          );
        final fakeRealtime = FakeChatRealtimeRepository();

        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(
          _buildChatTestApp(
            container: container,
            initialLocation: AppRoutes.chatThreadPath('conv-ai'),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Oanyeh · Compagnon IA'), findsOneWidget);
        expect(find.text('Votre espace à deux est ouvert.'), findsOneWidget);

        await tester.tap(
          find.byKey(
            ChatThreadPage.aiPromptChipKey(AiChatPromptType.icebreaker),
          ),
        );
        await tester.pumpAndSettle();

        expect(fakeRepo.triggerAiPromptCalls, 1);
        expect(fakeRepo.lastAiPromptType, AiChatPromptType.icebreaker);
        expect(find.text('Oanyeh suggestion (ICEBREAKER)'), findsOneWidget);

        await tester.tap(find.byKey(ChatThreadPage.aiToggleButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.toggleAiCompanionCalls, 1);
        expect(fakeRepo.lastToggledAiEnabled, isFalse);
        expect(
          find.textContaining("Interventions automatiques d'Oanyeh en pause"),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'ChatThreadPage supports WhatsApp-style quote-reply tagging, cancellation, and quoted bubble rendering',
      (WidgetTester tester) async {
        final fakeRepo = FakeChatRepository()
          ..conversationsPage1 = ConversationListPage(
            items: <ConversationItem>[
              makeConversation(
                conversationId: 'conv-reply',
                isReadOnly: false,
                partnerName: 'David',
              ),
            ],
            pagination: const ChatPagePagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..initialMessagesPage = MessageCursorPage(
            items: <ChatMessage>[
              makeMessage(
                messageId: 'msg-target-1',
                conversationId: 'conv-reply',
                senderId: 'partner-1',
                body: 'Quel est ton film préféré ?',
              ),
            ],
            hasMore: false,
          );
        final fakeRealtime = FakeChatRealtimeRepository();

        final container = ProviderContainer(
          overrides: <Override>[
            chatRepositoryProvider.overrideWithValue(fakeRepo),
            chatRealtimeRepositoryProvider.overrideWithValue(fakeRealtime),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRealtime.dispose();
        });

        await tester.pumpWidget(
          _buildChatTestApp(
            container: container,
            initialLocation: AppRoutes.chatThreadPath('conv-reply'),
          ),
        );
        await tester.pumpAndSettle();

        // Tap reply icon beside partner message
        await tester.tap(
          find.byKey(MessageBubble.replyActionKey('msg-target-1')),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(ChatThreadPage.replyPreviewBarKey), findsOneWidget);
        expect(find.text('Réponse à David'), findsOneWidget);

        // Cancel reply dismisses the bar
        await tester.tap(find.byKey(ChatThreadPage.cancelReplyButtonKey));
        await tester.pumpAndSettle();
        expect(find.byKey(ChatThreadPage.replyPreviewBarKey), findsNothing);

        // Re-select reply, type answer, and send
        await tester.tap(
          find.byKey(MessageBubble.replyActionKey('msg-target-1')),
        );
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(ChatComposerBar.inputFieldKey),
          'Interstellar sans hésiter !',
        );
        await tester.pump();
        await tester.tap(find.byKey(ChatComposerBar.sendButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.lastRestReplyToMessageId, 'msg-target-1');
        expect(find.byKey(ChatThreadPage.replyPreviewBarKey), findsNothing);
        expect(find.text('Interstellar sans hésiter !'), findsOneWidget);
        expect(find.text('Quel est ton film préféré ?'), findsNWidgets(2));
      },
    );
  });
}
