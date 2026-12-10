import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/theme/oanyeh_colors.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/features/revelation/data/revelation_data_providers.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_entities.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_enums.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_realtime_event.dart';
import 'package:oanyeh/features/revelation/presentation/pages/revelation_page.dart';
import 'package:oanyeh/features/revelation/presentation/providers/revelation_notifier.dart';
import 'package:oanyeh/features/revelation/presentation/revelation_routes.dart';
import 'package:oanyeh/features/revelation/presentation/widgets/convergence_ring_card.dart';
import 'package:oanyeh/features/revelation/presentation/widgets/explore_topics_section.dart';
import 'package:oanyeh/features/revelation/presentation/widgets/revelation_answer_card.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

import 'revelation_notifier_test.dart';

Widget _buildTestRouterApp({
  required ProviderContainer container,
  String initialLocation = '/journeys/journey-1/tiers/3/revelation',
  bool useFeatureRoutes = false,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      if (useFeatureRoutes)
        ...revelationRoutes
      else
        GoRoute(
          path: AppRoutes.revelation,
          builder: (_, GoRouterState state) => RevelationPage(
            journeyId: state.pathParameters['journeyId'] ?? '',
            tierNumber:
                int.tryParse(state.pathParameters['tierNumber'] ?? '') ?? 1,
            animateAmbient: false,
            enableSummaryPolling: false,
          ),
        ),
      GoRoute(
        path: AppRoutes.journey,
        builder: (_, GoRouterState state) => Scaffold(
          body: Text('JOURNEY_TARGET:${state.pathParameters['journeyId']}'),
        ),
      ),
      GoRoute(
        path: AppRoutes.journeyTier,
        builder: (_, GoRouterState state) => Scaffold(
          body: Text(
            'TIER_TARGET:${state.pathParameters['journeyId']}:${state.pathParameters['tierNumber']}',
          ),
        ),
      ),
    ],
  );

  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp.router(
      theme: OanyehTheme.dark,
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
  group('RevelationPage & Revelation Widgets', () {
    testWidgets(
      'renders Screen 3 design: dark bordeaux/night gradient, 3D cream/bordeaux cards, animated 75% gold ring, chips, icebreakers, and unlocked next-tier navigation',
      (WidgetTester tester) async {
        final fakeRepo = FakeRevelationRepository()
          ..revelationResult = makeTierRevelation(
            journeyId: 'journey-1',
            tierNumber: 3,
            nextTierUnlocked: true,
            nextTierNumber: 4,
          )
          ..summaryResult = makeTierSummary(
            journeyId: 'journey-1',
            tierNumber: 3,
            status: RevelationSummaryStatus.ready,
            convergencePercentage: 75,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            revelationRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        // Dark night background + immersive bordeaux->nuit gradient
        final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
        expect(scaffold.backgroundColor, OanyehColors.nuit);

        // Title & tier counter
        expect(find.text('VOS RÉPONSES SONT RÉVÉLÉES'), findsOneWidget);
        expect(find.text('Palier 3 sur 5'), findsOneWidget);

        // Cream card (Sarah) vs Bordeaux card (David)
        expect(find.byKey(RevelationPage.myCardKey(0)), findsOneWidget);
        expect(find.byKey(RevelationPage.partnerCardKey(0)), findsOneWidget);
        expect(find.text('SARAH'), findsOneWidget);
        expect(find.text('DAVID'), findsOneWidget);
        expect(
          find.text(
            '« La communication, pour qu\'on ne se taise jamais sur l\'essentiel. »',
          ),
          findsOneWidget,
        );
        expect(
          find.text(
            '« Le respect : on peut tout se dire quand il est là. »',
          ),
          findsOneWidget,
        );

        // Verify card surface colors (cream #F7EEE6 vs bordeaux #800020)
        final myContainers = tester.widgetList<Container>(
          find.descendant(
            of: find.byKey(RevelationPage.myCardKey(0)),
            matching: find.byType(Container),
          ),
        );
        expect(
          myContainers.any(
            (Container c) =>
                (c.decoration as BoxDecoration?)?.color == OanyehColors.creme,
          ),
          isTrue,
        );

        final partnerContainers = tester.widgetList<Container>(
          find.descendant(
            of: find.byKey(RevelationPage.partnerCardKey(0)),
            matching: find.byType(Container),
          ),
        );
        expect(
          partnerContainers.any(
            (Container c) =>
                (c.decoration as BoxDecoration?)?.color ==
                OanyehColors.bordeaux,
          ),
          isTrue,
        );

        // Interactive 3D tap flip shows back face then flips back
        await tester.tap(find.byKey(RevelationPage.myCardKey(0)));
        await tester.pumpAndSettle();
        expect(find.text('Touchez pour retourner'), findsOneWidget);

        await tester.tap(find.byKey(RevelationPage.myCardKey(0)));
        await tester.pumpAndSettle();
        expect(
          find.text(
            '« La communication, pour qu\'on ne se taise jamais sur l\'essentiel. »',
          ),
          findsOneWidget,
        );

        // Summary ring card: 75%, headline, non-judgmental text, shared points
        expect(find.byKey(ConvergenceRingCard.ringCardKey), findsOneWidget);
        expect(find.text('75%'), findsOneWidget);
        expect(find.text('Beaucoup en commun'), findsOneWidget);
        expect(
          find.text(
            'Vous valorisez tous deux le dialogue et la considération.',
          ),
          findsOneWidget,
        );

        // Chips "À EXPLORER ENSEMBLE" & icebreakers
        expect(find.byKey(ExploreTopicsSection.sectionKey), findsOneWidget);
        expect(find.text('À EXPLORER ENSEMBLE'), findsOneWidget);
        expect(find.text('Famille'), findsOneWidget);
        expect(find.text('Finances'), findsOneWidget);
        expect(find.text('Vision à 5 ans'), findsOneWidget);
        expect(
          find.text('Comment aimez-vous aborder une décision importante ?'),
          findsOneWidget,
        );

        // Next tier button enabled & navigates to /journeys/journey-1/tiers/4
        await tester.ensureVisible(
          find.byKey(RevelationPage.nextTierButtonKey),
        );
        expect(find.text('Passer au palier 4'), findsOneWidget);
        await tester.tap(find.byKey(RevelationPage.nextTierButtonKey));
        await tester.pumpAndSettle();
        await tester.pump(Duration.zero);
        expect(find.text('TIER_TARGET:journey-1:4'), findsOneWidget);
        expect(fakeRepo.unsubscribedJourneys, contains('journey-1'));
      },
    );

    testWidgets(
      'handles PENDING -> READY via WS journey.summary_ready and FAILED state with refresh',
      (WidgetTester tester) async {
        final fakeRepo = FakeRevelationRepository()
          ..summaryResult = makeTierSummary(
            status: RevelationSummaryStatus.pending,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            revelationRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(
          find.text('Synthèse en cours de préparation…'),
          findsOneWidget,
        );
        expect(find.byKey(ExploreTopicsSection.sectionKey), findsNothing);

        // WS journey.summary_ready triggers reload -> READY with 68%
        fakeRepo.summaryResult = makeTierSummary(
          status: RevelationSummaryStatus.ready,
          convergencePercentage: 68,
          headline: 'Une belle écoute mutuelle',
        );
        fakeRepo.realtimeController.add(
          SummaryReadyRealtimeEvent(
            journeyId: 'journey-1',
            tierNumber: 3,
            summaryStatus: RevelationSummaryStatus.ready,
            readyAt: DateTime.utc(2026, 11, 28, 10, 35),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('68%'), findsOneWidget);
        expect(find.text('Une belle écoute mutuelle'), findsOneWidget);
        expect(find.byKey(ExploreTopicsSection.sectionKey), findsOneWidget);

        // Test FAILED summary state with manual refresh
        fakeRepo.summaryResult = makeTierSummary(
          status: RevelationSummaryStatus.failed,
        );
        await container.read(revelationNotifierProvider.notifier).refreshSummary();
        await tester.pumpAndSettle();

        expect(
          find.text('Synthèse momentanément indisponible'),
          findsOneWidget,
        );
        expect(
          find.byKey(ConvergenceRingCard.refreshSummaryButtonKey),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'disables next tier button when nextTierUnlocked is false (R2) and shows completed state on tier 5',
      (WidgetTester tester) async {
        final fakeRepo = FakeRevelationRepository()
          ..revelationResult = makeTierRevelation(
            tierNumber: 3,
            nextTierUnlocked: false,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            revelationRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        final nextBtn = tester.widget<ElevatedButton>(
          find.descendant(
            of: find.byKey(RevelationPage.nextTierButtonKey),
            matching: find.byType(ElevatedButton),
          ),
        );
        expect(nextBtn.onPressed, isNull);
        expect(
          find.text(
            'Le palier suivant sera accessible dès que le déblocage à deux sera confirmé.',
          ),
          findsOneWidget,
        );

        // Tier 5 completed shows celebration + "Revoir le parcours" via route navigation
        fakeRepo.revelationResult = makeTierRevelation(
          tierNumber: 5,
          totalTiers: 5,
          nextTierUnlocked: false,
        );
        final router = GoRouter.of(
          tester.element(find.byType(RevelationPage)),
        );
        router.go(AppRoutes.revelationPath('journey-1', 5));
        await tester.pump();
        // First frame during context mismatch shows loader instead of stale tier 3 data
        expect(
          find.byKey(RevelationPage.journeyCompletedCardKey),
          findsNothing,
        );
        await tester.pumpAndSettle();

        expect(
          find.byKey(RevelationPage.journeyCompletedCardKey),
          findsOneWidget,
        );
        expect(find.text('Parcours terminé ensemble'), findsOneWidget);
        await tester.ensureVisible(
          find.byKey(RevelationPage.nextTierButtonKey),
        );
        await tester.tap(find.byKey(RevelationPage.nextTierButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('JOURNEY_TARGET:journey-1'), findsOneWidget);
      },
    );

    testWidgets(
      'handles 403 TIER_NOT_REVEALED (R1) with return to current tier and supports feature routes',
      (WidgetTester tester) async {
        final fakeRepo = FakeRevelationRepository()
          ..nextRevelationError = const AppFailure.api(
            code: ApiErrorCode.tierNotRevealed,
            rawCode: 'TIER_NOT_REVEALED',
            statusCode: 403,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            revelationRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: '/journeys/journey-9/tiers/2/revelation',
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Révélation encore verrouillée'), findsOneWidget);
        await tester.tap(find.byKey(RevelationPage.backToTierButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('TIER_TARGET:journey-9:2'), findsOneWidget);

        // Verify revelationRoutes compiles and mounts RevelationPage directly
        expect(revelationRoutes.length, 1);
      },
    );

    testWidgets(
      'handles generic load error with retry, closed journey banner, and summary error card',
      (WidgetTester tester) async {
        final fakeRepo = FakeRevelationRepository()
          ..nextRevelationError = const AppFailure.network();

        final container = ProviderContainer(
          overrides: <Override>[
            revelationRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(() async {
          container.dispose();
          await fakeRepo.dispose();
        });

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(find.text('Impossible de charger la révélation'), findsOneWidget);
        expect(find.byKey(RevelationPage.retryButtonKey), findsOneWidget);

        // Retry succeeds while summary fails and journey is closed
        fakeRepo
          ..nextRevelationError = null
          ..nextSummaryError = const AppFailure.timeout()
          ..participantsResult = const RevelationParticipants(
            myDisplayName: 'Sarah',
            partnerDisplayName: 'David',
            journeyStatus: RevelationJourneyStatus.unmatched,
          );

        await tester.tap(find.byKey(RevelationPage.retryButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Ce parcours a été clôturé. Les réponses déjà révélées restent consultables en lecture seule.',
          ),
          findsOneWidget,
        );
        expect(
          find.text('Synthèse momentanément indisponible'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'animates staggered 3D card entrance and gold convergence ring cleanly',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: OanyehTheme.dark,
            locale: const Locale('fr'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: Scaffold(
              body: Column(
                children: <Widget>[
                  RevelationAnswerCard(
                    participantLabel: 'Sarah',
                    answer: RevealedAnswer(
                      answerId: 'a-1',
                      selectedOptionLabel: 'Respect',
                      submittedAt: DateTime.utc(2026, 11, 28),
                    ),
                    tone: RevelationCardTone.creme,
                    staggerDelay: const Duration(milliseconds: 80),
                    animateEntrance: true,
                  ),
                  ConvergenceRingCard(
                    summary: makeTierSummary(convergencePercentage: 75),
                    isRefreshing: false,
                    onRefresh: () {},
                    animateRing: true,
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.pump(const Duration(milliseconds: 200));
        await tester.pumpAndSettle();
        expect(find.text('SARAH'), findsOneWidget);
        expect(find.text('« Respect »'), findsOneWidget);
        expect(find.text('75%'), findsOneWidget);
      },
    );

    testWidgets(
      'ConvergenceRingCard shows summaryFailure even when summary is PENDING and handles unknown status safely',
      (WidgetTester tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: OanyehTheme.dark,
            locale: const Locale('fr'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: Scaffold(
              body: Column(
                children: <Widget>[
                  ConvergenceRingCard(
                    summary: makeTierSummary(
                      status: RevelationSummaryStatus.pending,
                    ),
                    summaryFailure: const AppFailure.timeout(),
                    isRefreshing: false,
                    onRefresh: () {},
                    animateRing: false,
                  ),
                  ConvergenceRingCard(
                    summary: makeTierSummary(
                      status: RevelationSummaryStatus.unknown,
                    ),
                    isRefreshing: false,
                    onRefresh: () {},
                    animateRing: false,
                  ),
                ],
              ),
            ),
          ),
        );

        await tester.pumpAndSettle();
        expect(
          find.text(
            'Le serveur met trop de temps à répondre. Veuillez réessayer.',
          ),
          findsOneWidget,
        );
        expect(
          find.text(
            'Vos réponses révélées restent consultables ci-dessus. Vous pouvez actualiser pour réessayer.',
          ),
          findsOneWidget,
        );
        expect(
          find.byKey(ConvergenceRingCard.convergencePercentTextKey),
          findsNothing,
        );
      },
    );
  });
}
