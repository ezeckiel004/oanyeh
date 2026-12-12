import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/core/widgets/intertwined_rings.dart';
import 'package:oanyeh/features/discovery/data/discovery_data_providers.dart';
import 'package:oanyeh/features/discovery/domain/entities/daily_suggestion.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_enums.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_reference_labels.dart';
import 'package:oanyeh/features/discovery/domain/entities/match_entities.dart';
import 'package:oanyeh/features/discovery/domain/entities/partner_profile_summary.dart';
import 'package:oanyeh/features/discovery/presentation/discovery_routes.dart';
import 'package:oanyeh/features/discovery/presentation/pages/discovery_page.dart';
import 'package:oanyeh/features/discovery/presentation/pages/matches_page.dart';
import 'package:oanyeh/features/discovery/presentation/providers/discovery_notifier.dart';
import 'package:oanyeh/features/discovery/presentation/widgets/daily_quota_reached_view.dart';
import 'package:oanyeh/features/discovery/presentation/widgets/discovery_quota_header.dart';
import 'package:oanyeh/features/discovery/presentation/widgets/match_mode_choice_dialog.dart';
import 'package:oanyeh/features/discovery/presentation/widgets/mutual_match_modal.dart';
import 'package:oanyeh/features/discovery/presentation/widgets/suggestion_card.dart';
import 'package:oanyeh/features/discovery/presentation/widgets/user_search_sheet.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

import 'discovery_notifier_test.dart';

Widget _buildTestRouterApp({
  required ProviderContainer container,
  String initialLocation = AppRoutes.discovery,
  bool useFeatureRoutes = false,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      if (useFeatureRoutes)
        ...discoveryRoutes
      else ...<RouteBase>[
        GoRoute(
          path: AppRoutes.discovery,
          builder: (_, _) => const DiscoveryPage(animateRings: false),
        ),
        GoRoute(
          path: AppRoutes.matches,
          builder: (_, _) => const MatchesPage(),
        ),
      ],
      GoRoute(
        path: AppRoutes.journey,
        builder: (_, GoRouterState state) => Scaffold(
          body: Text('JOURNEY_TARGET:${state.pathParameters['journeyId']}'),
        ),
      ),
      GoRoute(
        path: AppRoutes.chatThread,
        builder: (_, GoRouterState state) => Scaffold(
          body: Text('CHAT_TARGET:${state.pathParameters['conversationId']}'),
        ),
      ),
      GoRoute(
        path: AppRoutes.profile,
        builder: (_, _) => const Scaffold(body: Text('PROFILE_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.safety,
        builder: (_, _) => const Scaffold(body: Text('SAFETY_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.conversations,
        builder: (_, _) => const Scaffold(body: Text('CONVERSATIONS_TARGET')),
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
  group('DiscoveryPage & MutualMatchModal & Quota & MatchesPage', () {
    testWidgets(
      'displays quota counter, D7 location filter, allows Passer and mode choice on BOTH partner',
      (WidgetTester tester) async {
        final s1 = makeSuggestion(
          id: 'sug-1',
          userId: 'u-1',
          name: 'David',
          rank: 1,
          mode: DiscoveryRelationshipMode.dating,
          distanceKm: 12,
        );
        final s2 = makeSuggestion(
          id: 'sug-2',
          userId: 'u-2',
          name: 'Samuel',
          rank: 2,
          mode: DiscoveryRelationshipMode.both,
          faith: DiscoveryFaithPreference.withFaith,
        );

        final fakeRepo = FakeDiscoveryRepository()
          ..suggestionsResult = DailySuggestionsPage(
            suggestionDateUtc: DateTime.utc(2026, 11, 28),
            dailyLimit: 5,
            remainingQuota: 3,
            items: <DailySuggestion>[s1, s2],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 2,
              totalPages: 1,
            ),
          )
          ..decisionOutcome = const DecisionOutcome(
            decision: DiscoveryDecisionType.pass,
            isMutualMatch: false,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(find.text('Découverte'), findsOneWidget);
        expect(find.text('3 / 5'), findsOneWidget);
        expect(find.text('3 suggestions restantes aujourd\'hui'), findsOneWidget);
        expect(find.text('David, 30 ans'), findsOneWidget);
        expect(find.text('À environ 12 km'), findsOneWidget);

        // Toggle D7 radius filter
        await tester.tap(find.byKey(DiscoveryQuotaHeader.radiusModeButtonKey));
        await tester.pumpAndSettle();
        expect(fakeRepo.lastLocationMode, DiscoveryLocationMode.radius);
        expect(
          find.byKey(DiscoveryQuotaHeader.radiusSliderKey),
          findsOneWidget,
        );

        // Switch back to COUNTRY default
        await tester.tap(find.byKey(DiscoveryQuotaHeader.countryModeButtonKey));
        await tester.pumpAndSettle();
        expect(fakeRepo.lastLocationMode, DiscoveryLocationMode.country);

        // Tap Passer on David
        await tester.ensureVisible(find.byKey(SuggestionCard.passButtonKey));
        await tester.tap(find.byKey(SuggestionCard.passButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.lastDecisionInput?.decision, DiscoveryDecisionType.pass);
        expect(find.text('2 / 5'), findsOneWidget);
        expect(find.text('Suggestion passée.'), findsOneWidget);
        expect(find.text('Samuel, 30 ans'), findsOneWidget);

        // Tap Entrer en parcours on Samuel (BOTH mode -> opens choice dialog)
        await tester.ensureVisible(
          find.byKey(SuggestionCard.interestedButtonKey),
        );
        await tester.tap(find.byKey(SuggestionCard.interestedButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Choisir le cadre du parcours'), findsOneWidget);
        await tester.tap(find.byKey(MatchModeChoiceDialog.friendshipOptionKey));
        await tester.pumpAndSettle();

        expect(
          fakeRepo.lastDecisionInput?.decision,
          DiscoveryDecisionType.interested,
        );
        expect(fakeRepo.lastDecisionInput?.mode, DiscoveryMatchMode.friendship);
        expect(
          find.text('Votre intérêt a bien été envoyé à Samuel.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'shows animated MutualMatchModal with IntertwinedRings and navigates to F4 journey and F6 chat',
      (WidgetTester tester) async {
        final s1 = makeSuggestion(
          id: 'sug-1',
          userId: 'u-1',
          name: 'David',
          mode: DiscoveryRelationshipMode.dating,
        );
        final s2 = makeSuggestion(
          id: 'sug-2',
          userId: 'u-2',
          name: 'Thomas',
          rank: 2,
          mode: DiscoveryRelationshipMode.friendship,
        );

        final fakeRepo = FakeDiscoveryRepository()
          ..suggestionsResult = DailySuggestionsPage(
            suggestionDateUtc: DateTime.utc(2026, 11, 28),
            dailyLimit: 5,
            remainingQuota: 4,
            items: <DailySuggestion>[s1, s2],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 2,
              totalPages: 1,
            ),
          )
          ..decisionOutcome = const DecisionOutcome(
            decision: DiscoveryDecisionType.interested,
            isMutualMatch: true,
            matchId: 'match-101',
            journeyId: 'journey-101',
            conversationId: 'conv-101',
          );

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(SuggestionCard.interestedButtonKey),
        );
        await tester.tap(find.byKey(SuggestionCard.interestedButtonKey));
        await tester.pumpAndSettle();

        expect(find.byKey(MutualMatchModal.modalKey), findsOneWidget);
        expect(find.byType(IntertwinedRings), findsOneWidget);
        expect(find.text("C'est réciproque !"), findsOneWidget);

        // Navigate to F4 journey
        await tester.tap(find.byKey(MutualMatchModal.startJourneyButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('JOURNEY_TARGET:journey-101'), findsOneWidget);
        expect(container.read(discoveryNotifierProvider).mutualMatch, isNull);

        // Second container to verify F6 chat navigation from mutual match modal
        final fakeRepo2 = FakeDiscoveryRepository()
          ..suggestionsResult = DailySuggestionsPage(
            suggestionDateUtc: DateTime.utc(2026, 11, 28),
            dailyLimit: 5,
            remainingQuota: 2,
            items: <DailySuggestion>[s2],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..decisionOutcome = const DecisionOutcome(
            decision: DiscoveryDecisionType.interested,
            isMutualMatch: true,
            matchId: 'match-202',
            journeyId: 'journey-202',
            conversationId: 'conv-202',
          );
        final container2 = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo2),
          ],
        );
        addTearDown(container2.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container2));
        await tester.pumpAndSettle();

        await tester.ensureVisible(
          find.byKey(SuggestionCard.interestedButtonKey),
        );
        await tester.tap(find.byKey(SuggestionCard.interestedButtonKey));
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(MutualMatchModal.openChatButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('CHAT_TARGET:conv-202'), findsOneWidget);
      },
    );

    testWidgets(
      'displays "Lenteur voulue" empty state when daily quota is reached and navigates to matches',
      (WidgetTester tester) async {
        final fakeRepo = FakeDiscoveryRepository()
          ..suggestionsResult = DailySuggestionsPage(
            suggestionDateUtc: DateTime.utc(2026, 11, 28),
            dailyLimit: 5,
            remainingQuota: 0,
            items: const <DailySuggestion>[],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 0,
              totalPages: 1,
            ),
          );

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(find.byKey(DailyQuotaReachedView.viewKey), findsOneWidget);
        expect(find.text('Lenteur voulue'), findsOneWidget);
        expect(find.text('0 / 5'), findsOneWidget);

        await tester.ensureVisible(
          find.byKey(DailyQuotaReachedView.viewMatchesButtonKey),
        );
        await tester.tap(
          find.byKey(DailyQuotaReachedView.viewMatchesButtonKey),
        );
        await tester.pumpAndSettle();

        expect(find.text('Vos matchs actifs'), findsOneWidget);
      },
    );

    testWidgets(
      'handles empty suggestions with radius reset, error retry, and MatchesPage unmatch flow',
      (WidgetTester tester) async {
        final fakeRepo = FakeDiscoveryRepository()
          ..nextSuggestionsError = const AppFailure.network();

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(find.text('Impossible de charger les suggestions'), findsOneWidget);

        // Retry with empty result (remainingQuota > 0)
        fakeRepo.nextSuggestionsError = null;
        fakeRepo.suggestionsResult = DailySuggestionsPage(
          suggestionDateUtc: DateTime.utc(2026, 11, 28),
          dailyLimit: 5,
          remainingQuota: 3,
          items: const <DailySuggestion>[],
          pagination: const DiscoveryPagination(
            page: 1,
            limit: 20,
            total: 0,
            totalPages: 1,
          ),
        );

        await tester.ensureVisible(find.byKey(DiscoveryPage.retryButtonKey));
        await tester.tap(find.byKey(DiscoveryPage.retryButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Aucune suggestion disponible'), findsOneWidget);

        // Switch to radius filter -> shows readable OutlinedButton reset to country button
        await tester.tap(find.byKey(DiscoveryQuotaHeader.radiusModeButtonKey));
        await tester.pumpAndSettle();

        final resetFinder = find.byKey(DiscoveryPage.resetCountryFilterButtonKey);
        expect(resetFinder, findsOneWidget);
        expect(tester.widget<OutlinedButton>(resetFinder), isA<OutlinedButton>());
        await tester.ensureVisible(resetFinder);
        await tester.tap(resetFinder);
        await tester.pumpAndSettle();
        expect(fakeRepo.lastLocationMode, DiscoveryLocationMode.country);

        // Navigate to MatchesPage via AppBar
        fakeRepo.matchesResult = MatchListPage(
          items: <MatchItem>[
            makeMatch(matchId: 'm-1', userId: 'u-1', name: 'David'),
          ],
          pagination: const DiscoveryPagination(
            page: 1,
            limit: 20,
            total: 1,
            totalPages: 1,
          ),
        );
        await tester.tap(find.byKey(DiscoveryPage.matchesNavButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('David, 31 ans'), findsOneWidget);

        // Unmatch flow with confirmation dialog
        await tester.ensureVisible(find.byKey(const Key('match_unmatch_m-1')));
        await tester.tap(find.byKey(const Key('match_unmatch_m-1')));
        await tester.pumpAndSettle();

        expect(find.text('Mettre fin au match avec David ?'), findsOneWidget);
        await tester.tap(find.byKey(MatchesPage.unmatchConfirmButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.lastUnmatchedId, 'm-1');
        expect(find.text('Le match a bien été clôturé.'), findsOneWidget);
        expect(find.text('Aucun match actif pour le moment'), findsOneWidget);

        // Empty matches CTA navigates back to discovery
        await tester.ensureVisible(
          find.byKey(MatchesPage.emptyDiscoverButtonKey),
        );
        await tester.tap(find.byKey(MatchesPage.emptyDiscoverButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('Découverte'), findsOneWidget);
      },
    );

    testWidgets(
      'discoveryRoutes wires /discovery and /matches cleanly and MatchesPage navigates to journey/chat',
      (WidgetTester tester) async {
        final fakeRepo = FakeDiscoveryRepository()
          ..matchesResult = MatchListPage(
            items: <MatchItem>[
              makeMatch(
                matchId: 'm-9',
                userId: 'u-9',
                name: 'Lucas',
                journeyId: 'j-9',
                conversationId: 'c-9',
              ),
            ],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          );

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.matches,
            useFeatureRoutes: true,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Lucas, 31 ans'), findsOneWidget);
        await tester.tap(find.byKey(const Key('match_open_journey_m-9')));
        await tester.pumpAndSettle();
        expect(find.text('JOURNEY_TARGET:j-9'), findsOneWidget);
      },
    );

    testWidgets(
      'intersects myMode ∩ partnerMode without mode dialog and translates reference keys on SuggestionCard',
      (WidgetTester tester) async {
        const sBothKeys = DailySuggestion(
          suggestionId: 'sug-ref-1',
          rank: 1,
          reasonTags: <String>['Lyon'],
          decided: false,
          profile: PartnerProfileSummary(
            userId: 'u-ref-1',
            displayName: 'Élodie',
            age: 29,
            city: 'Lyon',
            countryCode: 'FR',
            relationshipMode: DiscoveryRelationshipMode.both,
            faithPreference: DiscoveryFaithPreference.withoutFaith,
            intentions: <String>['serious_relationship', 'Amitié sincère'],
            values: <String>['honesty', 'Bienveillance'],
          ),
        );

        final fakeRepo = FakeDiscoveryRepository()
          ..myRelationshipModeResult = DiscoveryRelationshipMode.friendship
          ..referenceLabelsResult = const DiscoveryReferenceLabels(
            intentions: <String, String>{
              'serious_relationship': 'Relation sérieuse',
            },
            values: <String, String>{
              'honesty': 'Honnêteté',
            },
          )
          ..suggestionsResult = DailySuggestionsPage(
            suggestionDateUtc: DateTime.utc(2026, 11, 28),
            dailyLimit: 5,
            remainingQuota: 4,
            items: const <DailySuggestion>[sBothKeys],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..decisionOutcome = const DecisionOutcome(
            decision: DiscoveryDecisionType.interested,
            isMutualMatch: false,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        // Reference keys translated, already-translated raw strings preserved.
        expect(find.text('Relation sérieuse'), findsOneWidget);
        expect(find.text('Amitié sincère'), findsOneWidget);
        expect(find.text('Honnêteté'), findsOneWidget);
        expect(find.text('Bienveillance'), findsOneWidget);

        // Partner is BOTH, but myMode is FRIENDSHIP -> intersection is [FRIENDSHIP], no dialog!
        await tester.ensureVisible(
          find.byKey(SuggestionCard.interestedButtonKey),
        );
        await tester.tap(find.byKey(SuggestionCard.interestedButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Choisir le cadre du parcours'), findsNothing);
        expect(fakeRepo.lastDecisionInput?.mode, DiscoveryMatchMode.friendship);
        expect(
          find.text('Votre intérêt a bien été envoyé à Élodie.'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'SuggestionCard highlights incoming interest badge without raw INCOMING_INTEREST tag and MatchesPage shows incoming interests',
      (WidgetTester tester) async {
        const incomingSuggestion = DailySuggestion(
          suggestionId: 'sug-inc-1',
          rank: 1,
          reasonTags: <String>['INCOMING_INTEREST', 'SHARED_VALUES'],
          hasIncomingInterest: true,
          decided: false,
          profile: PartnerProfileSummary(
            userId: 'u-claire',
            displayName: 'Claire',
            age: 29,
            city: 'Paris',
            countryCode: 'FR',
            relationshipMode: DiscoveryRelationshipMode.dating,
            faithPreference: DiscoveryFaithPreference.withFaith,
            intentions: <String>[],
            values: <String>['Honnêteté'],
          ),
        );

        final incomingItem = IncomingInterestItem(
          fromUserId: 'u-claire',
          mode: DiscoveryMatchMode.dating,
          decidedAt: DateTime.utc(2026, 11, 28, 12, 0),
          profile: incomingSuggestion.profile,
        );

        final fakeRepo = FakeDiscoveryRepository()
          ..incomingInterestsResult = <IncomingInterestItem>[incomingItem]
          ..suggestionsResult = DailySuggestionsPage(
            suggestionDateUtc: DateTime.utc(2026, 11, 28),
            dailyLimit: 5,
            remainingQuota: 4,
            items: const <DailySuggestion>[incomingSuggestion],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..decisionOutcome = const DecisionOutcome(
            decision: DiscoveryDecisionType.interested,
            isMutualMatch: true,
            matchId: 'm-new',
            journeyId: 'j-new',
            conversationId: 'c-new',
          );

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(
          find.byKey(const Key('suggestion_incoming_interest_badge')),
          findsOneWidget,
        );
        expect(find.text('Vous a envoyé un intérêt'), findsOneWidget);
        expect(find.text('INCOMING_INTEREST'), findsNothing);
        expect(
          find.byKey(const Key('discovery_incoming_interests_banner')),
          findsOneWidget,
        );

        // Navigate to MatchesPage via incoming banner
        await tester.tap(
          find.byKey(const Key('discovery_incoming_interests_banner')),
        );
        await tester.pumpAndSettle();

        expect(find.text('Intérêts reçus'), findsOneWidget);
        expect(
          find.byKey(const Key('incoming_interest_card_u-claire')),
          findsOneWidget,
        );

        await tester.ensureVisible(
          find.byKey(const Key('incoming_interest_accept_u-claire')),
        );
        await tester.tap(
          find.byKey(const Key('incoming_interest_accept_u-claire')),
        );
        await tester.pumpAndSettle();

        expect(find.text("C'est réciproque !"), findsOneWidget);
        expect(fakeRepo.lastDecisionInput?.targetUserId, 'u-claire');
        expect(
          fakeRepo.lastDecisionInput?.decision,
          DiscoveryDecisionType.interested,
        );
      },
    );

    testWidgets(
      'SuggestionCard translates backend reason tag codes, bottom nav displays badge, and UserSearchSheet searches by pseudo',
      (WidgetTester tester) async {
        const taggedSuggestion = DailySuggestion(
          suggestionId: 'sug-tags',
          rank: 1,
          reasonTags: <String>['SHARED_VALUES', 'SAME_CITY'],
          decided: false,
          profile: PartnerProfileSummary(
            userId: 'u-lucas',
            displayName: 'Lucas',
            age: 32,
            city: 'Paris',
            countryCode: 'FR',
            relationshipMode: DiscoveryRelationshipMode.dating,
            faithPreference: DiscoveryFaithPreference.withoutFaith,
            intentions: <String>[],
            values: <String>[],
          ),
        );

        final fakeRepo = FakeDiscoveryRepository()
          ..suggestionsResult = DailySuggestionsPage(
            suggestionDateUtc: DateTime.utc(2026, 11, 28),
            dailyLimit: 5,
            remainingQuota: 4,
            items: const <DailySuggestion>[taggedSuggestion],
            pagination: const DiscoveryPagination(
              page: 1,
              limit: 20,
              total: 1,
              totalPages: 1,
            ),
          )
          ..searchResults = const <SearchProfileItem>[
            SearchProfileItem(
              profile: PartnerProfileSummary(
                userId: 'u-zoe',
                displayName: 'ZoeTest',
                age: 27,
                city: 'Cotonou',
                countryCode: 'BJ',
                relationshipMode: DiscoveryRelationshipMode.dating,
                faithPreference: DiscoveryFaithPreference.withoutFaith,
                intentions: <String>[],
                values: <String>[],
              ),
            ),
          ]
          ..decisionOutcome = const DecisionOutcome(
            decision: DiscoveryDecisionType.interested,
            isMutualMatch: false,
          );

        final container = ProviderContainer(
          overrides: <Override>[
            discoveryRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        expect(find.text('Valeurs communes'), findsOneWidget);
        expect(find.text('Même ville'), findsOneWidget);
        expect(find.text('SHARED_VALUES'), findsNothing);
        expect(find.text('Découvrir'), findsOneWidget);
        expect(find.text('Matchs'), findsOneWidget);
        expect(find.text('Messages'), findsOneWidget);
        expect(find.text('Profil'), findsOneWidget);

        await tester.tap(find.byKey(DiscoveryPage.searchTriggerKey));
        await tester.pumpAndSettle();

        await tester.enterText(find.byKey(UserSearchSheet.searchInputKey), 'Zoe');
        await tester.pump(const Duration(milliseconds: 400));
        await tester.pumpAndSettle();

        expect(find.byKey(const Key('search_result_card_u-zoe')), findsOneWidget);
        await tester.tap(find.byKey(const Key('search_result_action_u-zoe')));
        await tester.pumpAndSettle();

        expect(fakeRepo.lastDecisionInput?.targetUserId, 'u-zoe');
        expect(fakeRepo.lastDecisionInput?.fromSearch, isTrue);
      },
    );
  });
}
