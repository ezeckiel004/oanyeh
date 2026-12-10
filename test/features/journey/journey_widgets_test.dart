import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/theme/oanyeh_colors.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/features/journey/data/journey_data_providers.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_entities.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_enums.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_realtime_event.dart';
import 'package:oanyeh/features/journey/presentation/journey_routes.dart';
import 'package:oanyeh/features/journey/presentation/pages/journey_page.dart';
import 'package:oanyeh/features/journey/presentation/providers/journey_notifier.dart';
import 'package:oanyeh/features/journey/presentation/widgets/daily_limit_banner_card.dart';
import 'package:oanyeh/features/journey/presentation/widgets/journey_question_card.dart';
import 'package:oanyeh/features/journey/presentation/widgets/partner_waiting_banner.dart';
import 'package:oanyeh/features/journey/presentation/widgets/question_option_tile.dart';
import 'package:oanyeh/features/journey/presentation/widgets/tier_progress_path.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

import 'journey_notifier_test.dart';

Widget _buildTestRouterApp({
  required ProviderContainer container,
  String initialLocation = '/journeys/journey-1',
  bool useFeatureRoutes = false,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      if (useFeatureRoutes)
        ...journeyRoutes
      else ...<RouteBase>[
        GoRoute(
          path: AppRoutes.journey,
          builder: (_, GoRouterState state) => JourneyPage(
            journeyId: state.pathParameters['journeyId'] ?? '',
            animateAmbient: false,
          ),
        ),
        GoRoute(
          path: AppRoutes.journeyTier,
          builder: (_, GoRouterState state) => JourneyPage(
            journeyId: state.pathParameters['journeyId'] ?? '',
            initialTierNumber: int.tryParse(
              state.pathParameters['tierNumber'] ?? '',
            ),
            animateAmbient: false,
          ),
        ),
      ],
      GoRoute(
        path: AppRoutes.revelation,
        builder: (_, GoRouterState state) => Scaffold(
          body: Text(
            'REVELATION_TARGET:${state.pathParameters['journeyId']}:${state.pathParameters['tierNumber']}',
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.matches,
        builder: (_, _) => const Scaffold(body: Text('MATCHES_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.conversations,
        builder: (_, _) => const Scaffold(body: Text('CHAT_TARGET')),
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
  group('JourneyPage & Journey Widgets', () {
    testWidgets(
      'renders cream screen, duo avatars, 5-tier path with locks, ruby selection, optional note, and real-time WS waiting banner (R1, R2)',
      (WidgetTester tester) async {
        final fakeRepo = FakeJourneyRepository()
          ..journeyDetailResult = makeJourneyDetail(currentTierNumber: 3)
          ..tierDetails[3] = makeTierDetail(
            tierNumber: 3,
            partnerAnsweredCount: 1,
          )
          ..tierErrors[4] = const AppFailure.api(
            code: ApiErrorCode.tierLocked,
            rawCode: 'TIER_LOCKED',
            statusCode: 403,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            journeyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        // Background is cream #F7EEE6
        final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
        expect(scaffold.backgroundColor, OanyehColors.creme);

        // Duo header & tier counter
        expect(find.text('Palier 3 sur 5'), findsOneWidget);
        expect(find.text('Sarah & David'), findsOneWidget);
        expect(find.text('S'), findsOneWidget);
        expect(find.text('D'), findsOneWidget);

        // 5-tier path: 2 completed checkmarks + active node 3 + padlocks on 4 & 5
        for (var i = 1; i <= 5; i++) {
          expect(find.byKey(TierProgressPath.nodeKey(i)), findsOneWidget);
        }
        expect(find.byIcon(Icons.check_rounded), findsNWidgets(2));
        expect(find.byIcon(Icons.lock_outline_rounded), findsNWidgets(2));

        // Serif question card + category + options
        expect(find.text('VALEURS'), findsOneWidget);
        expect(
          find.text(
            'Qu\'est-ce qui compte le plus pour toi dans un engagement durable ?',
          ),
          findsOneWidget,
        );
        expect(find.text('Communication'), findsOneWidget);
        expect(find.text('Respect'), findsOneWidget);

        // Waiting banner visible with zero partner answer text (R1)
        expect(find.byKey(PartnerWaitingBanner.bannerKey), findsOneWidget);
        expect(
          find.text('En attente de la réponse de David…'),
          findsOneWidget,
        );
        expect(
          find.text('1 / 5 questions complétées par David'),
          findsOneWidget,
        );

        // WebSocket partner_answered updates progress in real time
        fakeRepo.realtimeController.add(
          PartnerAnsweredRealtimeEvent(
            journeyId: 'journey-1',
            tierNumber: 3,
            actorAnsweredCount: 3,
            totalQuestions: 5,
            actorCompletedTier: false,
            occurredAt: DateTime.utc(2026, 11, 28, 12, 10),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('3 / 5 questions complétées par David'),
          findsOneWidget,
        );

        // Tap locked tier 4 -> shows 403 TIER_LOCKED French banner
        await tester.tap(find.byKey(TierProgressPath.nodeKey(4)));
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Le palier 4 est encore verrouillé. Complétez d\'abord le palier précédent ensemble.',
          ),
          findsOneWidget,
        );

        // Select option 'Respect' -> fills tile with Rubis #9B111E
        await tester.ensureVisible(
          find.byKey(JourneyQuestionCard.optionKey('respect')),
        );
        await tester.tap(find.byKey(JourneyQuestionCard.optionKey('respect')));
        await tester.pumpAndSettle();

        final selectedTile = tester.widget<QuestionOptionTile>(
          find.byKey(JourneyQuestionCard.optionKey('respect')),
        );
        expect(selectedTile.isSelected, isTrue);

        // AnimatedContainer inside selected tile has rubis fill
        final containers = tester.widgetList<AnimatedContainer>(
          find.descendant(
            of: find.byKey(JourneyQuestionCard.optionKey('respect')),
            matching: find.byType(AnimatedContainer),
          ),
        );
        expect(
          containers.any(
            (AnimatedContainer c) =>
                (c.decoration as BoxDecoration?)?.color == OanyehColors.rubis,
          ),
          isTrue,
        );

        // Optional note field visible for CHOICE_WITH_NOTE
        await tester.enterText(
          find.byKey(JourneyQuestionCard.noteFieldKey),
          'Sans respect rien ne tient.',
        );
        await tester.pumpAndSettle();

        // Submit answer (not yet revealed)
        fakeRepo.submitAnswerOutcome = SubmitAnswerOutcome(
          myAnswer: MyQuestionAnswer(
            answerId: 'ans-1',
            selectedOptionKey: 'respect',
            selectedOptionLabel: 'Respect',
            textResponse: 'Sans respect rien ne tient.',
            submittedAt: DateTime.utc(2026, 11, 28, 12, 12),
          ),
          tierNumber: 3,
          tierStatus: TierStatus.inProgress,
          myAnsweredCount: 1,
          totalQuestions: 5,
          justRevealed: false,
          nextTierUnlocked: false,
        );

        await tester.ensureVisible(
          find.byKey(JourneyQuestionCard.submitButtonKey),
        );
        await tester.tap(find.byKey(JourneyQuestionCard.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.lastSubmitInput?.selectedOptionKey, 'respect');
        expect(
          fakeRepo.lastSubmitInput?.textResponse,
          'Sans respect rien ne tient.',
        );
        expect(
          find.text('Votre réponse a bien été enregistrée.'),
          findsOneWidget,
        );
        // Moved to Question 2 (SINGLE_CHOICE -> no note field)
        expect(
          find.text('Comment préfères-tu aborder un sujet sensible ?'),
          findsOneWidget,
        );
        expect(find.byKey(JourneyQuestionCard.noteFieldKey), findsNothing);
      },
    );

    testWidgets(
      'redirects automatically to F5 revelation when justRevealed == true',
      (WidgetTester tester) async {
        final fakeRepo = FakeJourneyRepository()
          ..journeyDetailResult = makeJourneyDetail(currentTierNumber: 3)
          ..tierDetails[3] = makeTierDetail(tierNumber: 3)
          ..submitAnswerOutcome = SubmitAnswerOutcome(
            myAnswer: MyQuestionAnswer(
              answerId: 'ans-last',
              selectedOptionKey: 'respect',
              selectedOptionLabel: 'Respect',
              submittedAt: DateTime.utc(2026, 11, 28, 12, 20),
            ),
            tierNumber: 3,
            tierStatus: TierStatus.completed,
            myAnsweredCount: 5,
            totalQuestions: 5,
            justRevealed: true,
            nextTierUnlocked: true,
            unlockedTierNumber: 4,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            journeyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(JourneyQuestionCard.optionKey('respect')),
        );
        await tester.tap(find.byKey(JourneyQuestionCard.optionKey('respect')));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(JourneyQuestionCard.submitButtonKey),
        );
        await tester.tap(find.byKey(JourneyQuestionCard.submitButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('REVELATION_TARGET:journey-1:3'), findsOneWidget);
      },
    );

    testWidgets(
      'redirects automatically to F5 revelation on WebSocket journey.tier_revealed',
      (WidgetTester tester) async {
        final fakeRepo = FakeJourneyRepository()
          ..journeyDetailResult = makeJourneyDetail(currentTierNumber: 2)
          ..tierDetails[2] = makeTierDetail(tierNumber: 2);

        final container = ProviderContainer(
          overrides: <Override>[
            journeyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        fakeRepo.realtimeController.add(
          TierRevealedRealtimeEvent(
            journeyId: 'journey-1',
            tierNumber: 2,
            unlockedTierNumber: 3,
            journeyCompleted: false,
            summaryStatus: JourneySummaryStatus.pending,
            revealedAt: DateTime.utc(2026, 11, 28, 12, 22),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('REVELATION_TARGET:journey-1:2'), findsOneWidget);
      },
    );

    testWidgets(
      'journeyRoutes renders ambient animations, error retry, openText submission, and unmatched state',
      (WidgetTester tester) async {
        final fakeRepo = FakeJourneyRepository()
          ..nextJourneyError = const AppFailure.network();

        final container = ProviderContainer(
          overrides: <Override>[
            journeyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: '/journeys/journey-9/tiers/3',
            useFeatureRoutes: true,
          ),
        );
        await tester.pump(const Duration(milliseconds: 200));

        expect(
          find.text('Impossible de charger ce parcours'),
          findsOneWidget,
        );

        // Retry with valid OPEN_TEXT question
        fakeRepo.nextJourneyError = null;
        fakeRepo.journeyDetailResult = makeJourneyDetail(
          journeyId: 'journey-9',
          currentTierNumber: 3,
        );
        fakeRepo.tierDetails[3] = makeTierDetail(
          journeyId: 'journey-9',
          tierNumber: 3,
          questions: const <TierQuestion>[
            TierQuestion(
              journeyQuestionId: 'jq-open',
              orderIndex: 1,
              category: QuestionCategory.futurePlans,
              questionType: JourneyQuestionType.openText,
              promptText: 'Quel projet te tient à cœur ?',
              options: <QuestionOption>[],
              partnerHasAnswered: false,
            ),
          ],
        );

        await tester.tap(find.byKey(JourneyPage.retryButtonKey));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));

        expect(find.text('Quel projet te tient à cœur ?'), findsOneWidget);
        expect(find.text('PROJETS D\'AVENIR'), findsOneWidget);

        await tester.enterText(
          find.byKey(JourneyQuestionCard.noteFieldKey),
          'Voyager ensemble avec sérénité.',
        );
        await tester.pump(const Duration(milliseconds: 100));

        // Submit OPEN_TEXT answer
        fakeRepo.submitAnswerOutcome = SubmitAnswerOutcome(
          myAnswer: MyQuestionAnswer(
            answerId: 'ans-open',
            textResponse: 'Voyager ensemble avec sérénité.',
            submittedAt: DateTime.utc(2026, 11, 28, 12, 28),
          ),
          tierNumber: 3,
          tierStatus: TierStatus.inProgress,
          myAnsweredCount: 1,
          totalQuestions: 5,
          justRevealed: false,
          nextTierUnlocked: false,
        );
        await tester.ensureVisible(
          find.byKey(JourneyQuestionCard.submitButtonKey),
        );
        await tester.tap(find.byKey(JourneyQuestionCard.submitButtonKey));
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          find.text('Votre réponse enregistrée'),
          findsOneWidget,
        );
        expect(
          find.text('Voyager ensemble avec sérénité.'),
          findsOneWidget,
        );

        // Receive UNMATCHED event via WS
        fakeRepo.realtimeController.add(
          JourneyStatusChangedRealtimeEvent(
            journeyId: 'journey-9',
            status: JourneyStatus.unmatched,
            changedAt: DateTime.utc(2026, 11, 28, 12, 30),
          ),
        );
        await tester.pump(const Duration(milliseconds: 400));

        expect(
          find.text('Ce parcours a été clôturé suite à la fin du match.'),
          findsOneWidget,
        );

        // Tap back button -> falls back to Matches target
        await tester.tap(find.byKey(const Key('journey_back_button')));
        await tester.pumpAndSettle();
        expect(find.text('MATCHES_TARGET'), findsOneWidget);
      },
    );

    testWidgets(
      'displays fallback initial V when displayName is blank and surfaces pull-to-refresh error banner with retry',
      (WidgetTester tester) async {
        final fakeRepo = FakeJourneyRepository()
          ..myIdentityResult = const JourneyMyIdentity(displayName: '   ')
          ..journeyDetailResult = makeJourneyDetail(currentTierNumber: 3)
          ..tierDetails[3] = makeTierDetail(tierNumber: 3);

        final container = ProviderContainer(
          overrides: <Override>[
            journeyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(find.text('Vous & David'), findsOneWidget);
        expect(find.text('V'), findsOneWidget);
        expect(find.text('?'), findsNothing);

        // Simulate pull-to-refresh failure while journey is already loaded
        fakeRepo.nextJourneyError = const AppFailure.network();
        await container
            .read(journeyNotifierProvider.notifier)
            .loadJourney('journey-1');
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Connexion impossible. Vérifiez votre accès internet et réessayez.',
          ),
          findsOneWidget,
        );
        expect(find.text('Réessayer'), findsOneWidget);

        // Tapping retry recovers cleanly
        fakeRepo.nextJourneyError = null;
        await tester.tap(find.text('Réessayer'));
        await tester.pumpAndSettle();
        expect(
          find.text(
            'Connexion impossible. Vérifiez votre accès internet et réessayez.',
          ),
          findsNothing,
        );
      },
    );

    testWidgets(
      'renders 6 chapter chips for 30 tiers, switches chapters, and shows DailyLimitBannerCard with chat CTA',
      (WidgetTester tester) async {
        final thirtyTiers = List<JourneyTierBadge>.generate(30, (int idx) {
          final tierNumber = idx + 1;
          final chapterNumber = ((tierNumber - 1) ~/ 5) + 1;
          return JourneyTierBadge(
            tierNumber: tierNumber,
            chapterNumber: chapterNumber,
            chapterTitle: 'Chapitre $chapterNumber',
            status: tierNumber <= 6
                ? (tierNumber < 6 ? TierStatus.completed : TierStatus.inProgress)
                : TierStatus.locked,
            questionsCount: 10,
            myAnsweredCount: tierNumber < 6 ? 10 : 0,
            partnerAnsweredCount: tierNumber < 6 ? 10 : 0,
            isRevealed: tierNumber < 6,
            isAiGenerated: tierNumber > 1,
          );
        });

        final fakeRepo = FakeJourneyRepository()
          ..journeyDetailResult = JourneyDetail(
            journeyId: 'journey-30',
            matchId: 'match-30',
            mode: JourneyMode.dating,
            faithMode: JourneyFaithMode.withFaith,
            status: JourneyStatus.active,
            currentTierNumber: 1,
            totalTiers: 30,
            startedAt: DateTime.utc(2026, 12, 10, 8, 0),
            partner: const JourneyPartnerSummary(
              userId: 'partner-1',
              displayName: 'David',
              age: 31,
              city: 'Lyon',
              countryCode: 'FR',
              faithPreference: JourneyFaithMode.withFaith,
            ),
            tiers: thirtyTiers,
            dailyTiersCompletedCount: 2,
            dailyTierLimit: 2,
            dailyLimitReached: true,
            nextTierAvailableAt: DateTime.utc(2026, 12, 11, 0, 0),
          )
          ..tierDetails[1] = makeTierDetail(tierNumber: 1)
          ..tierDetails[6] = TierDetail(
            journeyId: 'journey-30',
            tierNumber: 6,
            totalTiers: 30,
            status: TierStatus.inProgress,
            isRevealed: false,
            myAnsweredCount: 0,
            partnerAnsweredCount: 0,
            totalQuestions: 1,
            summaryAvailable: false,
            chapterNumber: 2,
            chapterTitle: 'Chapitre 2',
            isAiGenerated: true,
            questions: <TierQuestion>[
              const TierQuestion(
                journeyQuestionId: 'q-ai-6',
                orderIndex: 1,
                category: QuestionCategory.humorAndFun,
                questionType: JourneyQuestionType.openText,
                promptText: 'Quelle invention du quotidien vous ferait rire ?',
                options: <QuestionOption>[],
                partnerHasAnswered: false,
                isAiGenerated: true,
              ),
            ],
          );

        final container = ProviderContainer(
          overrides: <Override>[
            journeyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: '/journeys/journey-30',
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byKey(DailyLimitBannerCard.cardKey), findsOneWidget);
        expect(find.text('Pause quotidienne atteinte'), findsOneWidget);
        expect(find.byKey(TierProgressPath.chapterChipKey(1)), findsOneWidget);
        expect(find.byKey(TierProgressPath.chapterChipKey(6)), findsOneWidget);

        await tester.tap(find.byKey(TierProgressPath.chapterChipKey(2)));
        await tester.pumpAndSettle();

        expect(find.byKey(TierProgressPath.nodeKey(6)), findsOneWidget);
        expect(find.text('Personnalisée par IA'), findsOneWidget);
        expect(find.text('Humour & Fun'), findsOneWidget);

        await tester.ensureVisible(
          find.byKey(DailyLimitBannerCard.openChatButtonKey),
        );
        await tester.tap(find.byKey(DailyLimitBannerCard.openChatButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('CHAT_TARGET'), findsOneWidget);
      },
    );
  });
}
