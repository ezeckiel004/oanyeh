import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/discovery/data/discovery_data_providers.dart';
import 'package:oanyeh/features/discovery/domain/entities/daily_suggestion.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_enums.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_reference_labels.dart';
import 'package:oanyeh/features/discovery/domain/entities/match_entities.dart';
import 'package:oanyeh/features/discovery/domain/entities/partner_profile_summary.dart';
import 'package:oanyeh/features/discovery/domain/repositories/discovery_repository.dart';
import 'package:oanyeh/features/discovery/presentation/providers/discovery_notifier.dart';

class FakeDiscoveryRepository implements DiscoveryRepository {
  DailySuggestionsPage? suggestionsResult;
  DailySuggestionsPage? nextSuggestionsPageResult;
  DecisionOutcome decisionOutcome = const DecisionOutcome(
    decision: DiscoveryDecisionType.pass,
    isMutualMatch: false,
  );
  MatchListPage? matchesResult;
  MatchListPage? nextMatchesPageResult;
  List<IncomingInterestItem> incomingInterestsResult =
      const <IncomingInterestItem>[];
  List<SearchProfileItem> searchResults = const <SearchProfileItem>[];
  DiscoveryRelationshipMode? myRelationshipModeResult;
  DiscoveryReferenceLabels referenceLabelsResult =
      const DiscoveryReferenceLabels();
  Future<DailySuggestionsPage> Function(int page)? customGetDailySuggestions;

  AppFailure? nextSuggestionsError;
  AppFailure? nextDecisionError;
  AppFailure? nextMatchesError;
  AppFailure? nextIncomingInterestsError;
  AppFailure? nextSearchError;
  AppFailure? nextUnmatchError;
  AppFailure? nextProfileModeError;
  AppFailure? nextReferenceLabelsError;

  int getDailySuggestionsCalls = 0;
  int submitDecisionCalls = 0;
  int listMatchesCalls = 0;
  int getIncomingInterestsCalls = 0;
  int searchProfilesCalls = 0;
  int unmatchCalls = 0;
  int getMyRelationshipModeCalls = 0;
  int getReferenceLabelsCalls = 0;

  DiscoveryLocationMode? lastLocationMode;
  int? lastRadiusKm;
  int? lastSuggestionsPage;
  int? lastMatchesPage;
  SubmitDecisionInput? lastDecisionInput;
  String? lastUnmatchedId;

  @override
  Future<DailySuggestionsPage> getDailySuggestions({
    int page = 1,
    int limit = 20,
    DiscoveryLocationMode locationMode = DiscoveryLocationMode.country,
    int? radiusKm,
  }) async {
    getDailySuggestionsCalls++;
    lastSuggestionsPage = page;
    lastLocationMode = locationMode;
    lastRadiusKm = radiusKm;
    if (customGetDailySuggestions != null) {
      return customGetDailySuggestions!(page);
    }
    if (nextSuggestionsError != null) {
      throw nextSuggestionsError!;
    }
    if (page > 1 && nextSuggestionsPageResult != null) {
      return nextSuggestionsPageResult!;
    }
    return suggestionsResult ??
        DailySuggestionsPage(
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
  }

  @override
  Future<DecisionOutcome> submitDecision(SubmitDecisionInput input) async {
    submitDecisionCalls++;
    lastDecisionInput = input;
    if (nextDecisionError != null) {
      throw nextDecisionError!;
    }
    return decisionOutcome;
  }

  @override
  Future<MatchListPage> listMatches({
    int page = 1,
    int limit = 20,
  }) async {
    listMatchesCalls++;
    lastMatchesPage = page;
    if (nextMatchesError != null) {
      throw nextMatchesError!;
    }
    if (page > 1 && nextMatchesPageResult != null) {
      return nextMatchesPageResult!;
    }
    return matchesResult ??
        const MatchListPage(
          items: <MatchItem>[],
          pagination: DiscoveryPagination(
            page: 1,
            limit: 20,
            total: 0,
            totalPages: 1,
          ),
        );
  }

  @override
  Future<List<IncomingInterestItem>> getIncomingInterests() async {
    getIncomingInterestsCalls++;
    if (nextIncomingInterestsError != null) {
      throw nextIncomingInterestsError!;
    }
    return incomingInterestsResult;
  }

  @override
  Future<List<SearchProfileItem>> searchProfiles(String query) async {
    searchProfilesCalls++;
    if (nextSearchError != null) {
      throw nextSearchError!;
    }
    final q = query.trim().toLowerCase();
    return searchResults
        .where((SearchProfileItem item) =>
            item.profile.displayName.toLowerCase().contains(q))
        .toList(growable: false);
  }

  @override
  Future<void> unmatch(String matchId) async {
    unmatchCalls++;
    lastUnmatchedId = matchId;
    if (nextUnmatchError != null) {
      throw nextUnmatchError!;
    }
  }

  @override
  Future<DiscoveryRelationshipMode?> getMyRelationshipMode() async {
    getMyRelationshipModeCalls++;
    if (nextProfileModeError != null) {
      throw nextProfileModeError!;
    }
    return myRelationshipModeResult;
  }

  @override
  Future<DiscoveryReferenceLabels> getReferenceLabels() async {
    getReferenceLabelsCalls++;
    if (nextReferenceLabelsError != null) {
      throw nextReferenceLabelsError!;
    }
    return referenceLabelsResult;
  }
}

DailySuggestion makeSuggestion({
  required String id,
  required String userId,
  required String name,
  int rank = 1,
  bool decided = false,
  DiscoveryRelationshipMode mode = DiscoveryRelationshipMode.dating,
  DiscoveryFaithPreference faith = DiscoveryFaithPreference.withoutFaith,
  int? distanceKm,
}) {
  return DailySuggestion(
    suggestionId: id,
    rank: rank,
    reasonTags: const <String>['Valeurs communes', 'Lyon'],
    decided: decided,
    profile: PartnerProfileSummary(
      userId: userId,
      displayName: name,
      age: 30,
      city: 'Lyon',
      countryCode: 'FR',
      distanceKm: distanceKm,
      bio: 'À l’écoute et sincère.',
      relationshipMode: mode,
      faithPreference: faith,
      intentions: const <String>['Relation sérieuse'],
      values: const <String>['Honnêteté', 'Respect'],
    ),
  );
}

MatchItem makeMatch({
  required String matchId,
  required String userId,
  required String name,
  String? journeyId = 'journey-1',
  String? conversationId = 'conv-1',
  DiscoveryMatchMode mode = DiscoveryMatchMode.dating,
  DiscoveryMatchStatus status = DiscoveryMatchStatus.active,
}) {
  return MatchItem(
    matchId: matchId,
    journeyId: journeyId,
    conversationId: conversationId,
    effectiveMode: mode,
    status: status,
    matchedAt: DateTime.utc(2026, 11, 28, 10, 30),
    partner: PartnerProfileSummary(
      userId: userId,
      displayName: name,
      age: 31,
      city: 'Lyon',
      countryCode: 'FR',
      distanceKm: 8,
      relationshipMode: DiscoveryRelationshipMode.both,
      faithPreference: DiscoveryFaithPreference.withFaith,
      intentions: const <String>['Fondation durable'],
      values: const <String>['Bienveillance'],
    ),
  );
}

void main() {
  group('DiscoveryNotifier', () {
    late FakeDiscoveryRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeDiscoveryRepository();
      container = ProviderContainer(
        overrides: <Override>[
          discoveryRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('loadSuggestions populates quota, pending suggestions and handles errors', () async {
      final s1 = makeSuggestion(
        id: 'sug-1',
        userId: 'user-1',
        name: 'David',
        rank: 1,
      );
      final s2 = makeSuggestion(
        id: 'sug-2',
        userId: 'user-2',
        name: 'Luc',
        rank: 2,
        decided: true,
      );
      fakeRepo.suggestionsResult = DailySuggestionsPage(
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
      );

      final notifier = container.read(discoveryNotifierProvider.notifier);
      await notifier.loadSuggestions();

      var state = container.read(discoveryNotifierProvider);
      expect(state.status, DiscoveryLoadStatus.ready);
      expect(state.dailyLimit, 5);
      expect(state.remainingQuota, 3);
      expect(state.pendingSuggestions, <DailySuggestion>[s1]);
      expect(state.currentSuggestion, s1);
      expect(state.isQuotaReached, isFalse);

      fakeRepo.nextSuggestionsError = const AppFailure.network();
      await notifier.loadSuggestions();
      state = container.read(discoveryNotifierProvider);
      expect(state.status, DiscoveryLoadStatus.error);
      expect(state.failure, isA<NetworkFailure>());
    });

    test('setLocationMode switches between COUNTRY and RADIUS with clamped radiusKm', () async {
      final notifier = container.read(discoveryNotifierProvider.notifier);

      await notifier.setLocationMode(
        DiscoveryLocationMode.radius,
        radiusKm: 750,
      );

      expect(fakeRepo.lastLocationMode, DiscoveryLocationMode.radius);
      expect(fakeRepo.lastRadiusKm, 500);
      expect(
        container.read(discoveryNotifierProvider).locationMode,
        DiscoveryLocationMode.radius,
      );
      expect(container.read(discoveryNotifierProvider).radiusKm, 500);

      await notifier.setLocationMode(DiscoveryLocationMode.country);
      expect(fakeRepo.lastLocationMode, DiscoveryLocationMode.country);
      expect(fakeRepo.lastRadiusKm, isNull);
    });

    test('loadMoreSuggestions appends new page and handles errors', () async {
      final s1 = makeSuggestion(id: 'sug-1', userId: 'u-1', name: 'David');
      final s2 = makeSuggestion(
        id: 'sug-2',
        userId: 'u-2',
        name: 'Marc',
        rank: 2,
      );

      fakeRepo.suggestionsResult = DailySuggestionsPage(
        suggestionDateUtc: DateTime.utc(2026, 11, 28),
        dailyLimit: 5,
        remainingQuota: 5,
        items: <DailySuggestion>[s1],
        pagination: const DiscoveryPagination(
          page: 1,
          limit: 1,
          total: 2,
          totalPages: 2,
        ),
      );
      fakeRepo.nextSuggestionsPageResult = DailySuggestionsPage(
        suggestionDateUtc: DateTime.utc(2026, 11, 28),
        dailyLimit: 5,
        remainingQuota: 4,
        items: <DailySuggestion>[s1, s2],
        pagination: const DiscoveryPagination(
          page: 2,
          limit: 1,
          total: 2,
          totalPages: 2,
        ),
      );

      final notifier = container.read(discoveryNotifierProvider.notifier);
      await notifier.loadSuggestions();
      await notifier.loadMoreSuggestions();

      var state = container.read(discoveryNotifierProvider);
      expect(fakeRepo.lastSuggestionsPage, 2);
      expect(state.suggestions.length, 2);
      expect(state.canLoadMoreSuggestions, isFalse);

      // Should no-op when no next page remains.
      await notifier.loadMoreSuggestions();
      expect(fakeRepo.getDailySuggestionsCalls, 2);

      // Test error during loadMoreSuggestions.
      fakeRepo.suggestionsResult = DailySuggestionsPage(
        suggestionDateUtc: DateTime.utc(2026, 11, 28),
        dailyLimit: 5,
        remainingQuota: 5,
        items: <DailySuggestion>[s1],
        pagination: const DiscoveryPagination(
          page: 1,
          limit: 1,
          total: 2,
          totalPages: 2,
        ),
      );
      await notifier.loadSuggestions();
      fakeRepo.nextSuggestionsError = const AppFailure.timeout();
      await notifier.loadMoreSuggestions();

      state = container.read(discoveryNotifierProvider);
      expect(state.isLoadingMoreSuggestions, isFalse);
      expect(state.failure, isA<TimeoutFailure>());
    });

    test('submitDecision handles PASS, INTERESTED, mutual match, 429 quota limit, and generic failure', () async {
      final s1 = makeSuggestion(
        id: 'sug-1',
        userId: 'user-1',
        name: 'David',
        rank: 1,
      );
      final s2 = makeSuggestion(
        id: 'sug-2',
        userId: 'user-2',
        name: 'Luc',
        rank: 2,
        mode: DiscoveryRelationshipMode.both,
      );
      final s3 = makeSuggestion(
        id: 'sug-3',
        userId: 'user-3',
        name: 'Paul',
        rank: 3,
      );

      fakeRepo.suggestionsResult = DailySuggestionsPage(
        suggestionDateUtc: DateTime.utc(2026, 11, 28),
        dailyLimit: 5,
        remainingQuota: 3,
        items: <DailySuggestion>[s1, s2, s3],
        pagination: const DiscoveryPagination(
          page: 1,
          limit: 20,
          total: 3,
          totalPages: 1,
        ),
      );

      final notifier = container.read(discoveryNotifierProvider.notifier);
      await notifier.loadSuggestions();

      // 1. PASS decision
      fakeRepo.decisionOutcome = const DecisionOutcome(
        decision: DiscoveryDecisionType.pass,
        isMutualMatch: false,
      );
      await notifier.submitDecision(
        suggestion: s1,
        decision: DiscoveryDecisionType.pass,
        mode: DiscoveryMatchMode.dating,
      );
      var state = container.read(discoveryNotifierProvider);
      expect(state.remainingQuota, 2);
      expect(state.currentSuggestion?.suggestionId, 'sug-2');
      expect(state.decisionFeedback, DiscoveryDecisionFeedbackKind.passed);

      // 2. INTERESTED without mutual match
      fakeRepo.decisionOutcome = const DecisionOutcome(
        decision: DiscoveryDecisionType.interested,
        isMutualMatch: false,
      );
      await notifier.submitDecision(
        suggestion: s2,
        decision: DiscoveryDecisionType.interested,
        mode: DiscoveryMatchMode.friendship,
      );
      state = container.read(discoveryNotifierProvider);
      expect(state.remainingQuota, 1);
      expect(state.currentSuggestion?.suggestionId, 'sug-3');
      expect(state.decisionFeedback, DiscoveryDecisionFeedbackKind.interested);
      expect(state.decisionFeedbackPartnerName, 'Luc');

      // 3. INTERESTED with mutual match
      fakeRepo.decisionOutcome = const DecisionOutcome(
        decision: DiscoveryDecisionType.interested,
        isMutualMatch: true,
        matchId: 'match-3',
        journeyId: 'journey-3',
        conversationId: 'conv-3',
      );
      await notifier.submitDecision(
        suggestion: s3,
        decision: DiscoveryDecisionType.interested,
        mode: DiscoveryMatchMode.dating,
      );
      state = container.read(discoveryNotifierProvider);
      expect(state.remainingQuota, 0);
      expect(state.isQuotaReached, isTrue);
      expect(state.mutualMatch?.matchId, 'match-3');
      expect(state.mutualMatch?.journeyId, 'journey-3');
      expect(state.mutualMatch?.conversationId, 'conv-3');

      notifier.dismissMutualMatch();
      expect(container.read(discoveryNotifierProvider).mutualMatch, isNull);

      // 4. 429 DAILY_SUGGESTION_LIMIT_REACHED transitions to quota reached
      final s4 = makeSuggestion(id: 'sug-4', userId: 'user-4', name: 'Marc');
      fakeRepo.suggestionsResult = DailySuggestionsPage(
        suggestionDateUtc: DateTime.utc(2026, 11, 28),
        dailyLimit: 5,
        remainingQuota: 1,
        items: <DailySuggestion>[s4],
        pagination: const DiscoveryPagination(
          page: 1,
          limit: 20,
          total: 1,
          totalPages: 1,
        ),
      );
      await notifier.loadSuggestions();
      fakeRepo.nextDecisionError = const AppFailure.api(
        code: ApiErrorCode.dailySuggestionLimitReached,
        rawCode: 'DAILY_SUGGESTION_LIMIT_REACHED',
        statusCode: 429,
      );
      final quotaOutcome = await notifier.submitDecision(
        suggestion: s4,
        decision: DiscoveryDecisionType.interested,
        mode: DiscoveryMatchMode.dating,
      );
      expect(quotaOutcome, isNull);
      state = container.read(discoveryNotifierProvider);
      expect(state.isQuotaReached, isTrue);
      expect(state.remainingQuota, 0);

      // 5. Generic AppFailure preserves suggestion and exposes failure
      fakeRepo.nextDecisionError = const AppFailure.network();
      await notifier.loadSuggestions();
      await notifier.submitDecision(
        suggestion: s4,
        decision: DiscoveryDecisionType.pass,
        mode: DiscoveryMatchMode.dating,
      );
      state = container.read(discoveryNotifierProvider);
      expect(state.failure, isA<NetworkFailure>());
      notifier.clearFeedback();
      expect(container.read(discoveryNotifierProvider).failure, isNull);
    });

    test('loadMatches, loadMoreMatches and unmatch update active matches list', () async {
      final m1 = makeMatch(matchId: 'm-1', userId: 'u-1', name: 'David');
      final m2 = makeMatch(
        matchId: 'm-2',
        userId: 'u-2',
        name: 'Samuel',
        mode: DiscoveryMatchMode.friendship,
      );

      fakeRepo.matchesResult = MatchListPage(
        items: <MatchItem>[m1],
        pagination: const DiscoveryPagination(
          page: 1,
          limit: 1,
          total: 2,
          totalPages: 2,
        ),
      );
      fakeRepo.nextMatchesPageResult = MatchListPage(
        items: <MatchItem>[m2],
        pagination: const DiscoveryPagination(
          page: 2,
          limit: 1,
          total: 2,
          totalPages: 2,
        ),
      );

      final notifier = container.read(discoveryNotifierProvider.notifier);
      await notifier.loadMatches();
      expect(container.read(discoveryNotifierProvider).activeMatches, <MatchItem>[m1]);

      await notifier.loadMoreMatches();
      expect(
        container.read(discoveryNotifierProvider).activeMatches,
        <MatchItem>[m1, m2],
      );

      // Unmatch failure keeps item and sets matchesFailure
      fakeRepo.nextUnmatchError = const AppFailure.api(
        code: ApiErrorCode.notFound,
        rawCode: 'NOT_FOUND',
        statusCode: 404,
      );
      final failed = await notifier.unmatch('m-1');
      expect(failed, isFalse);
      expect(
        container.read(discoveryNotifierProvider).matchesFailure,
        isA<ApiFailure>(),
      );

      // Unmatch success removes match and sets unmatchSuccess
      fakeRepo.nextUnmatchError = null;
      final ok = await notifier.unmatch('m-1');
      expect(ok, isTrue);
      final state = container.read(discoveryNotifierProvider);
      expect(state.unmatchSuccess, isTrue);
      expect(state.activeMatches, <MatchItem>[m2]);

      // Error on loadMatches
      fakeRepo.nextMatchesError = const AppFailure.network();
      await notifier.loadMatches();
      expect(
        container.read(discoveryNotifierProvider).matchesStatus,
        DiscoveryLoadStatus.error,
      );
    });

    test('generation guard ignores stale loadSuggestions and clears mutualMatch & isLoadingMoreSuggestions', () async {
      final staleCompleter = Completer<DailySuggestionsPage>();
      final freshCompleter = Completer<DailySuggestionsPage>();
      var callCount = 0;

      fakeRepo.myRelationshipModeResult = DiscoveryRelationshipMode.friendship;
      fakeRepo.referenceLabelsResult = const DiscoveryReferenceLabels(
        intentions: <String, String>{'serious_relationship': 'Relation sérieuse'},
        values: <String, String>{'honesty': 'Honnêteté'},
      );
      fakeRepo.customGetDailySuggestions = (int _) {
        callCount++;
        return callCount == 1 ? staleCompleter.future : freshCompleter.future;
      };

      final notifier = container.read(discoveryNotifierProvider.notifier);
      final firstFuture = notifier.loadSuggestions(
        locationMode: DiscoveryLocationMode.country,
      );
      final secondFuture = notifier.loadSuggestions(
        locationMode: DiscoveryLocationMode.radius,
        radiusKm: 40,
      );

      final freshItem = makeSuggestion(
        id: 'fresh-1',
        userId: 'u-fresh',
        name: 'Fresh',
      );
      freshCompleter.complete(
        DailySuggestionsPage(
          suggestionDateUtc: DateTime.utc(2026, 11, 28),
          dailyLimit: 5,
          remainingQuota: 4,
          items: <DailySuggestion>[freshItem],
          pagination: const DiscoveryPagination(
            page: 1,
            limit: 20,
            total: 1,
            totalPages: 1,
          ),
        ),
      );
      await secondFuture;

      staleCompleter.complete(
        DailySuggestionsPage(
          suggestionDateUtc: DateTime.utc(2026, 11, 28),
          dailyLimit: 5,
          remainingQuota: 1,
          items: <DailySuggestion>[
            makeSuggestion(id: 'stale-1', userId: 'u-stale', name: 'Stale'),
          ],
          pagination: const DiscoveryPagination(
            page: 1,
            limit: 20,
            total: 1,
            totalPages: 1,
          ),
        ),
      );
      await firstFuture;

      final state = container.read(discoveryNotifierProvider);
      expect(state.currentSuggestion?.suggestionId, 'fresh-1');
      expect(state.remainingQuota, 4);
      expect(state.myRelationshipMode, DiscoveryRelationshipMode.friendship);
      expect(
        state.referenceLabels.resolveIntention('serious_relationship'),
        'Relation sérieuse',
      );
      expect(state.isLoadingMoreSuggestions, isFalse);
      expect(state.mutualMatch, isNull);
    });

    test('loadIncomingInterests & respondToIncomingInterest handle accept mutual match cleanly', () async {
      final incoming = IncomingInterestItem(
        fromUserId: 'u-david',
        mode: DiscoveryMatchMode.dating,
        decidedAt: DateTime.utc(2026, 11, 28, 11, 30),
        profile: const PartnerProfileSummary(
          userId: 'u-david',
          displayName: 'David',
          age: 31,
          city: 'Lyon',
          countryCode: 'FR',
          relationshipMode: DiscoveryRelationshipMode.dating,
          faithPreference: DiscoveryFaithPreference.withoutFaith,
          intentions: <String>['Relation sérieuse'],
          values: <String>['Honnêteté'],
        ),
      );
      fakeRepo
        ..incomingInterestsResult = <IncomingInterestItem>[incoming]
        ..decisionOutcome = const DecisionOutcome(
          decision: DiscoveryDecisionType.interested,
          isMutualMatch: true,
          matchId: 'match-inc-1',
          journeyId: 'journey-inc-1',
          conversationId: 'conv-inc-1',
        );

      final container = ProviderContainer(
        overrides: <Override>[
          discoveryRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      addTearDown(container.dispose);

      final notifier = container.read(discoveryNotifierProvider.notifier);
      await notifier.loadIncomingInterests();

      expect(
        container.read(discoveryNotifierProvider).incomingInterests,
        <IncomingInterestItem>[incoming],
      );

      final outcome = await notifier.respondToIncomingInterest(
        interest: incoming,
        decision: DiscoveryDecisionType.interested,
        mode: DiscoveryMatchMode.dating,
      );

      expect(outcome?.isMutualMatch, isTrue);
      final updatedState = container.read(discoveryNotifierProvider);
      expect(updatedState.incomingInterests, isEmpty);
      expect(updatedState.mutualMatch?.matchId, 'match-inc-1');
      expect(updatedState.mutualMatch?.journeyId, 'journey-inc-1');
      expect(fakeRepo.lastDecisionInput?.targetUserId, 'u-david');
    });

    test('searchProfiles & submitDecisionFromSearch send fromSearch=true cleanly', () async {
      const resultItem = SearchProfileItem(
        profile: PartnerProfileSummary(
          userId: 'u-searched',
          displayName: 'ClaireB',
          age: 28,
          city: 'Lyon',
          countryCode: 'FR',
          relationshipMode: DiscoveryRelationshipMode.dating,
          faithPreference: DiscoveryFaithPreference.withoutFaith,
          intentions: <String>[],
          values: <String>[],
        ),
      );
      fakeRepo
        ..searchResults = const <SearchProfileItem>[resultItem]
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

      final notifier = container.read(discoveryNotifierProvider.notifier);
      await notifier.searchProfiles('claire');

      final searchState = container.read(discoveryNotifierProvider);
      expect(searchState.searchResults, hasLength(1));

      await notifier.submitDecisionFromSearch(
        item: resultItem,
        decision: DiscoveryDecisionType.interested,
        mode: DiscoveryMatchMode.dating,
      );

      expect(fakeRepo.lastDecisionInput?.fromSearch, isTrue);
      expect(
        container.read(discoveryNotifierProvider).searchResults.single.alreadyDecided,
        isTrue,
      );
    });
  });
}
