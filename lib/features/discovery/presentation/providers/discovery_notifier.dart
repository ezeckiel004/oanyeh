import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/app_failure.dart';
import '../../data/discovery_data_providers.dart';
import '../../domain/entities/daily_suggestion.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_policy.dart';
import '../../domain/entities/discovery_reference_labels.dart';
import '../../domain/entities/match_entities.dart';
import '../../domain/repositories/discovery_repository.dart';

enum DiscoveryLoadStatus { initial, loading, ready, error }

enum DiscoveryDecisionFeedbackKind { passed, interested }

/// Presentation state for daily discovery suggestions, quota, D7 location filter,
/// mutual match celebration, and active matches list (F3).
class DiscoveryState {
  const DiscoveryState({
    this.status = DiscoveryLoadStatus.initial,
    this.matchesStatus = DiscoveryLoadStatus.initial,
    this.suggestions = const <DailySuggestion>[],
    this.suggestionsPagination,
    this.dailyLimit = DiscoveryPolicy.defaultDailyLimit,
    this.remainingQuota = 0,
    this.locationMode = DiscoveryLocationMode.country,
    this.radiusKm = DiscoveryPolicy.defaultRadiusKm,
    this.myRelationshipMode,
    this.referenceLabels = const DiscoveryReferenceLabels(),
    this.matches = const <MatchItem>[],
    this.matchesPagination,
    this.incomingInterests = const <IncomingInterestItem>[],
    this.isLoadingIncomingInterests = false,
    this.respondingIncomingUserId,
    this.searchQuery = '',
    this.searchResults = const <SearchProfileItem>[],
    this.isSearching = false,
    this.searchFailure,
    this.submittingSearchUserId,
    this.isSubmittingDecision = false,
    this.isLoadingMoreSuggestions = false,
    this.isLoadingMoreMatches = false,
    this.unmatchingMatchId,
    this.mutualMatch,
    this.decisionFeedback,
    this.decisionFeedbackPartnerName,
    this.unmatchSuccess = false,
    this.failure,
    this.matchesFailure,
  });

  final DiscoveryLoadStatus status;
  final DiscoveryLoadStatus matchesStatus;
  final List<DailySuggestion> suggestions;
  final DiscoveryPagination? suggestionsPagination;
  final int dailyLimit;
  final int remainingQuota;
  final DiscoveryLocationMode locationMode;
  final int radiusKm;
  final DiscoveryRelationshipMode? myRelationshipMode;
  final DiscoveryReferenceLabels referenceLabels;
  final List<MatchItem> matches;
  final DiscoveryPagination? matchesPagination;
  final List<IncomingInterestItem> incomingInterests;
  final bool isLoadingIncomingInterests;
  final String? respondingIncomingUserId;
  final String searchQuery;
  final List<SearchProfileItem> searchResults;
  final bool isSearching;
  final AppFailure? searchFailure;
  final String? submittingSearchUserId;
  final bool isSubmittingDecision;
  final bool isLoadingMoreSuggestions;
  final bool isLoadingMoreMatches;
  final String? unmatchingMatchId;
  final MutualMatchCelebration? mutualMatch;
  final DiscoveryDecisionFeedbackKind? decisionFeedback;
  final String? decisionFeedbackPartnerName;
  final bool unmatchSuccess;
  final AppFailure? failure;
  final AppFailure? matchesFailure;

  bool get isLoadingSuggestions => status == DiscoveryLoadStatus.loading;
  bool get isLoadingMatches => matchesStatus == DiscoveryLoadStatus.loading;

  List<DailySuggestion> get pendingSuggestions => suggestions
      .where((DailySuggestion s) => !s.decided)
      .toList(growable: false);

  DailySuggestion? get currentSuggestion =>
      pendingSuggestions.isEmpty ? null : pendingSuggestions.first;

  bool get isQuotaReached =>
      status == DiscoveryLoadStatus.ready &&
      DiscoveryPolicy.isQuotaExhausted(
        remainingQuota: remainingQuota,
        undecidedItems: pendingSuggestions,
      );

  bool get isEmptyWithoutQuotaExhaustion =>
      status == DiscoveryLoadStatus.ready &&
      !isQuotaReached &&
      pendingSuggestions.isEmpty;

  bool get canLoadMoreSuggestions =>
      suggestionsPagination?.hasNextPage ?? false;

  bool get canLoadMoreMatches => matchesPagination?.hasNextPage ?? false;

  List<MatchItem> get activeMatches => matches
      .where((MatchItem m) => m.status == DiscoveryMatchStatus.active)
      .toList(growable: false);

  DiscoveryState copyWith({
    DiscoveryLoadStatus? status,
    DiscoveryLoadStatus? matchesStatus,
    List<DailySuggestion>? suggestions,
    DiscoveryPagination? suggestionsPagination,
    bool clearSuggestionsPagination = false,
    int? dailyLimit,
    int? remainingQuota,
    DiscoveryLocationMode? locationMode,
    int? radiusKm,
    DiscoveryRelationshipMode? myRelationshipMode,
    bool clearMyRelationshipMode = false,
    DiscoveryReferenceLabels? referenceLabels,
    List<MatchItem>? matches,
    DiscoveryPagination? matchesPagination,
    bool clearMatchesPagination = false,
    List<IncomingInterestItem>? incomingInterests,
    bool? isLoadingIncomingInterests,
    String? respondingIncomingUserId,
    bool clearRespondingIncomingUserId = false,
    String? searchQuery,
    List<SearchProfileItem>? searchResults,
    bool? isSearching,
    AppFailure? searchFailure,
    bool clearSearchFailure = false,
    String? submittingSearchUserId,
    bool clearSubmittingSearchUserId = false,
    bool? isSubmittingDecision,
    bool? isLoadingMoreSuggestions,
    bool? isLoadingMoreMatches,
    String? unmatchingMatchId,
    bool clearUnmatchingMatchId = false,
    MutualMatchCelebration? mutualMatch,
    bool clearMutualMatch = false,
    DiscoveryDecisionFeedbackKind? decisionFeedback,
    bool clearDecisionFeedback = false,
    String? decisionFeedbackPartnerName,
    bool clearDecisionFeedbackPartnerName = false,
    bool? unmatchSuccess,
    AppFailure? failure,
    bool clearFailure = false,
    AppFailure? matchesFailure,
    bool clearMatchesFailure = false,
  }) {
    return DiscoveryState(
      status: status ?? this.status,
      matchesStatus: matchesStatus ?? this.matchesStatus,
      suggestions: suggestions ?? this.suggestions,
      suggestionsPagination: clearSuggestionsPagination
          ? null
          : (suggestionsPagination ?? this.suggestionsPagination),
      dailyLimit: dailyLimit ?? this.dailyLimit,
      remainingQuota: remainingQuota ?? this.remainingQuota,
      locationMode: locationMode ?? this.locationMode,
      radiusKm: radiusKm ?? this.radiusKm,
      myRelationshipMode: clearMyRelationshipMode
          ? null
          : (myRelationshipMode ?? this.myRelationshipMode),
      referenceLabels: referenceLabels ?? this.referenceLabels,
      matches: matches ?? this.matches,
      matchesPagination: clearMatchesPagination
          ? null
          : (matchesPagination ?? this.matchesPagination),
      incomingInterests: incomingInterests ?? this.incomingInterests,
      isLoadingIncomingInterests:
          isLoadingIncomingInterests ?? this.isLoadingIncomingInterests,
      respondingIncomingUserId: clearRespondingIncomingUserId
          ? null
          : (respondingIncomingUserId ?? this.respondingIncomingUserId),
      searchQuery: searchQuery ?? this.searchQuery,
      searchResults: searchResults ?? this.searchResults,
      isSearching: isSearching ?? this.isSearching,
      searchFailure: clearSearchFailure
          ? null
          : (searchFailure ?? this.searchFailure),
      submittingSearchUserId: clearSubmittingSearchUserId
          ? null
          : (submittingSearchUserId ?? this.submittingSearchUserId),
      isSubmittingDecision: isSubmittingDecision ?? this.isSubmittingDecision,
      isLoadingMoreSuggestions:
          isLoadingMoreSuggestions ?? this.isLoadingMoreSuggestions,
      isLoadingMoreMatches: isLoadingMoreMatches ?? this.isLoadingMoreMatches,
      unmatchingMatchId: clearUnmatchingMatchId
          ? null
          : (unmatchingMatchId ?? this.unmatchingMatchId),
      mutualMatch: clearMutualMatch ? null : (mutualMatch ?? this.mutualMatch),
      decisionFeedback: clearDecisionFeedback
          ? null
          : (decisionFeedback ?? this.decisionFeedback),
      decisionFeedbackPartnerName: clearDecisionFeedbackPartnerName
          ? null
          : (decisionFeedbackPartnerName ?? this.decisionFeedbackPartnerName),
      unmatchSuccess: unmatchSuccess ?? this.unmatchSuccess,
      failure: clearFailure ? null : (failure ?? this.failure),
      matchesFailure:
          clearMatchesFailure ? null : (matchesFailure ?? this.matchesFailure),
    );
  }
}

/// Manages daily suggestions, D7 location filter, decisions, mutual match modal,
/// and active matches list (F3).
class DiscoveryNotifier extends Notifier<DiscoveryState> {
  DiscoveryRepository get _repository => ref.read(discoveryRepositoryProvider);

  int _suggestionsGeneration = 0;
  int _matchesGeneration = 0;
  int _incomingInterestsGeneration = 0;
  int _searchGeneration = 0;

  @override
  DiscoveryState build() => const DiscoveryState();

  void clearFeedback() {
    state = state.copyWith(
      clearFailure: true,
      clearMatchesFailure: true,
      clearDecisionFeedback: true,
      clearDecisionFeedbackPartnerName: true,
      unmatchSuccess: false,
    );
  }

  void dismissMutualMatch() {
    state = state.copyWith(clearMutualMatch: true);
  }

  Future<DiscoveryRelationshipMode?> _safeLoadMyRelationshipMode() async {
    try {
      return await _repository.getMyRelationshipMode();
    } on AppFailure {
      return state.myRelationshipMode;
    }
  }

  Future<DiscoveryReferenceLabels> _safeLoadReferenceLabels() async {
    if (state.referenceLabels.intentions.isNotEmpty ||
        state.referenceLabels.values.isNotEmpty) {
      return state.referenceLabels;
    }
    try {
      return await _repository.getReferenceLabels();
    } on AppFailure {
      return state.referenceLabels;
    }
  }

  Future<void> loadIncomingInterests() async {
    final generation = ++_incomingInterestsGeneration;
    state = state.copyWith(isLoadingIncomingInterests: true);
    try {
      final items = await _repository.getIncomingInterests();
      if (generation != _incomingInterestsGeneration) {
        return;
      }
      state = state.copyWith(
        incomingInterests: items,
        isLoadingIncomingInterests: false,
      );
    } on AppFailure {
      if (generation != _incomingInterestsGeneration) {
        return;
      }
      state = state.copyWith(isLoadingIncomingInterests: false);
    }
  }

  Future<void> loadSuggestions({
    DiscoveryLocationMode? locationMode,
    int? radiusKm,
  }) async {
    final generation = ++_suggestionsGeneration;
    unawaited(loadIncomingInterests());
    final targetMode = locationMode ?? state.locationMode;
    final targetRadius = DiscoveryPolicy.clampRadiusKm(
      radiusKm ?? state.radiusKm,
    );

    state = state.copyWith(
      status: DiscoveryLoadStatus.loading,
      locationMode: targetMode,
      radiusKm: targetRadius,
      isLoadingMoreSuggestions: false,
      isSubmittingDecision: false,
      clearMutualMatch: true,
      clearFailure: true,
      clearDecisionFeedback: true,
      clearDecisionFeedbackPartnerName: true,
    );

    try {
      final pageFuture = _repository.getDailySuggestions(
        page: 1,
        limit: DiscoveryPolicy.defaultPageSize,
        locationMode: targetMode,
        radiusKm:
            targetMode == DiscoveryLocationMode.radius ? targetRadius : null,
      );
      final myModeFuture = _safeLoadMyRelationshipMode();
      final referenceLabelsFuture = _safeLoadReferenceLabels();

      final page = await pageFuture;
      final myMode = await myModeFuture;
      final referenceLabels = await referenceLabelsFuture;

      if (generation != _suggestionsGeneration) {
        return;
      }

      state = state.copyWith(
        status: DiscoveryLoadStatus.ready,
        suggestions: page.items,
        suggestionsPagination: page.pagination,
        dailyLimit: page.dailyLimit,
        remainingQuota: page.remainingQuota,
        myRelationshipMode: myMode,
        referenceLabels: referenceLabels,
        isLoadingMoreSuggestions: false,
        clearFailure: true,
      );
    } on AppFailure catch (failure) {
      if (generation != _suggestionsGeneration) {
        return;
      }
      state = state.copyWith(
        status: DiscoveryLoadStatus.error,
        isLoadingMoreSuggestions: false,
        failure: failure,
      );
    }
  }

  Future<void> loadMoreSuggestions() async {
    final pagination = state.suggestionsPagination;
    if (state.isLoadingMoreSuggestions ||
        pagination == null ||
        !pagination.hasNextPage) {
      return;
    }

    final generation = _suggestionsGeneration;
    state = state.copyWith(
      isLoadingMoreSuggestions: true,
      clearFailure: true,
    );

    try {
      final nextPage = await _repository.getDailySuggestions(
        page: pagination.page + 1,
        limit: pagination.limit,
        locationMode: state.locationMode,
        radiusKm: state.locationMode == DiscoveryLocationMode.radius
            ? state.radiusKm
            : null,
      );

      if (generation != _suggestionsGeneration) {
        return;
      }

      final existingIds = state.suggestions
          .map((DailySuggestion item) => item.suggestionId)
          .toSet();
      final merged = <DailySuggestion>[
        ...state.suggestions,
        for (final item in nextPage.items)
          if (!existingIds.contains(item.suggestionId)) item,
      ];

      state = state.copyWith(
        suggestions: merged,
        suggestionsPagination: nextPage.pagination,
        dailyLimit: nextPage.dailyLimit,
        remainingQuota: nextPage.remainingQuota,
        isLoadingMoreSuggestions: false,
      );
    } on AppFailure catch (failure) {
      if (generation != _suggestionsGeneration) {
        return;
      }
      state = state.copyWith(
        isLoadingMoreSuggestions: false,
        failure: failure,
      );
    }
  }

  Future<void> setLocationMode(
    DiscoveryLocationMode mode, {
    int? radiusKm,
  }) {
    return loadSuggestions(
      locationMode: mode,
      radiusKm: radiusKm ?? state.radiusKm,
    );
  }

  Future<DecisionOutcome?> submitDecision({
    required DailySuggestion suggestion,
    required DiscoveryDecisionType decision,
    required DiscoveryMatchMode mode,
  }) async {
    if (state.isSubmittingDecision) {
      return null;
    }

    final generation = _suggestionsGeneration;
    state = state.copyWith(
      isSubmittingDecision: true,
      clearFailure: true,
      clearDecisionFeedback: true,
      clearDecisionFeedbackPartnerName: true,
      clearMutualMatch: true,
    );

    try {
      final outcome = await _repository.submitDecision(
        SubmitDecisionInput(
          targetUserId: suggestion.profile.userId,
          decision: decision,
          mode: mode,
        ),
      );

      if (generation != _suggestionsGeneration) {
        return null;
      }

      final updatedSuggestions = state.suggestions
          .map(
            (DailySuggestion item) =>
                item.suggestionId == suggestion.suggestionId
                    ? item.copyWith(decided: true)
                    : item,
          )
          .toList(growable: false);
      final remainingIncoming = state.incomingInterests
          .where(
            (IncomingInterestItem item) =>
                item.fromUserId != suggestion.profile.userId,
          )
          .toList(growable: false);

      final nextRemaining = (state.remainingQuota - 1).clamp(
        0,
        state.dailyLimit,
      );

      if (outcome.isMutualMatch) {
        state = state.copyWith(
          suggestions: updatedSuggestions,
          incomingInterests: remainingIncoming,
          remainingQuota: nextRemaining,
          isSubmittingDecision: false,
          mutualMatch: MutualMatchCelebration(
            partner: suggestion.profile,
            mode: mode,
            matchId: outcome.matchId,
            journeyId: outcome.journeyId,
            conversationId: outcome.conversationId,
          ),
          clearFailure: true,
        );
      } else {
        state = state.copyWith(
          suggestions: updatedSuggestions,
          incomingInterests: remainingIncoming,
          remainingQuota: nextRemaining,
          isSubmittingDecision: false,
          decisionFeedback: decision == DiscoveryDecisionType.pass
              ? DiscoveryDecisionFeedbackKind.passed
              : DiscoveryDecisionFeedbackKind.interested,
          decisionFeedbackPartnerName: suggestion.profile.displayName,
          clearFailure: true,
        );
      }
      return outcome;
    } on ApiFailure catch (failure) {
      if (generation != _suggestionsGeneration) {
        return null;
      }
      if (failure.code == ApiErrorCode.dailySuggestionLimitReached) {
        final exhausted = state.suggestions
            .map((DailySuggestion item) => item.copyWith(decided: true))
            .toList(growable: false);
        state = state.copyWith(
          status: DiscoveryLoadStatus.ready,
          suggestions: exhausted,
          remainingQuota: 0,
          isSubmittingDecision: false,
          clearFailure: true,
        );
        return null;
      }
      state = state.copyWith(
        isSubmittingDecision: false,
        failure: failure,
      );
      return null;
    } on AppFailure catch (failure) {
      if (generation != _suggestionsGeneration) {
        return null;
      }
      state = state.copyWith(
        isSubmittingDecision: false,
        failure: failure,
      );
      return null;
    }
  }

  Future<DecisionOutcome?> respondToIncomingInterest({
    required IncomingInterestItem interest,
    required DiscoveryDecisionType decision,
    required DiscoveryMatchMode mode,
  }) async {
    if (state.respondingIncomingUserId != null) {
      return null;
    }

    final generation = _matchesGeneration;
    state = state.copyWith(
      respondingIncomingUserId: interest.fromUserId,
      clearMatchesFailure: true,
      clearDecisionFeedback: true,
      clearDecisionFeedbackPartnerName: true,
      clearMutualMatch: true,
    );

    try {
      final outcome = await _repository.submitDecision(
        SubmitDecisionInput(
          targetUserId: interest.fromUserId,
          decision: decision,
          mode: mode,
        ),
      );
      if (generation != _matchesGeneration) {
        return null;
      }

      final remainingIncoming = state.incomingInterests
          .where(
            (IncomingInterestItem item) =>
                item.fromUserId != interest.fromUserId,
          )
          .toList(growable: false);
      final updatedSuggestions = state.suggestions
          .map(
            (DailySuggestion item) =>
                item.profile.userId == interest.fromUserId
                    ? item.copyWith(decided: true)
                    : item,
          )
          .toList(growable: false);

      if (outcome.isMutualMatch) {
        state = state.copyWith(
          incomingInterests: remainingIncoming,
          suggestions: updatedSuggestions,
          clearRespondingIncomingUserId: true,
          clearMatchesFailure: true,
          mutualMatch: MutualMatchCelebration(
            partner: interest.profile,
            mode: mode,
            matchId: outcome.matchId,
            journeyId: outcome.journeyId,
            conversationId: outcome.conversationId,
          ),
        );
        unawaited(loadMatches());
      } else {
        state = state.copyWith(
          incomingInterests: remainingIncoming,
          suggestions: updatedSuggestions,
          clearRespondingIncomingUserId: true,
          clearMatchesFailure: true,
          decisionFeedback: decision == DiscoveryDecisionType.pass
              ? DiscoveryDecisionFeedbackKind.passed
              : DiscoveryDecisionFeedbackKind.interested,
          decisionFeedbackPartnerName: interest.profile.displayName,
        );
      }
      return outcome;
    } on AppFailure catch (failure) {
      if (generation != _matchesGeneration) {
        return null;
      }
      state = state.copyWith(
        clearRespondingIncomingUserId: true,
        matchesFailure: failure,
      );
      return null;
    }
  }

  void clearSearch() {
    _searchGeneration++;
    state = state.copyWith(
      searchQuery: '',
      searchResults: const <SearchProfileItem>[],
      isSearching: false,
      clearSearchFailure: true,
      clearSubmittingSearchUserId: true,
    );
  }

  Future<void> searchProfiles(String query) async {
    final trimmed = query.trim();
    if (trimmed.length < 2) {
      _searchGeneration++;
      state = state.copyWith(
        searchQuery: query,
        searchResults: const <SearchProfileItem>[],
        isSearching: false,
        clearSearchFailure: true,
      );
      return;
    }

    final generation = ++_searchGeneration;
    state = state.copyWith(
      searchQuery: query,
      isSearching: true,
      clearSearchFailure: true,
    );

    try {
      final results = await _repository.searchProfiles(trimmed);
      if (generation != _searchGeneration) {
        return;
      }
      state = state.copyWith(
        searchResults: results,
        isSearching: false,
        clearSearchFailure: true,
      );
    } on AppFailure catch (failure) {
      if (generation != _searchGeneration) {
        return;
      }
      state = state.copyWith(
        isSearching: false,
        searchFailure: failure,
      );
    }
  }

  Future<DecisionOutcome?> submitDecisionFromSearch({
    required SearchProfileItem item,
    required DiscoveryDecisionType decision,
    required DiscoveryMatchMode mode,
  }) async {
    if (state.submittingSearchUserId != null) {
      return null;
    }

    final targetId = item.profile.userId;
    state = state.copyWith(
      submittingSearchUserId: targetId,
      clearSearchFailure: true,
      clearDecisionFeedback: true,
      clearDecisionFeedbackPartnerName: true,
      clearMutualMatch: true,
    );

    try {
      final outcome = await _repository.submitDecision(
        SubmitDecisionInput(
          targetUserId: targetId,
          decision: decision,
          mode: mode,
          fromSearch: true,
        ),
      );

      final updatedResults = state.searchResults
          .map(
            (SearchProfileItem row) => row.profile.userId == targetId
                ? row.copyWith(
                    alreadyDecided: true,
                    alreadyMatched: outcome.isMutualMatch,
                    matchId: outcome.matchId,
                    journeyId: outcome.journeyId,
                    conversationId: outcome.conversationId,
                  )
                : row,
          )
          .toList(growable: false);

      final remainingIncoming = state.incomingInterests
          .where((IncomingInterestItem row) => row.fromUserId != targetId)
          .toList(growable: false);

      final nextRemainingQuota = item.hasIncomingInterest
          ? state.remainingQuota
          : (state.remainingQuota - 1).clamp(0, state.dailyLimit);

      if (outcome.isMutualMatch) {
        state = state.copyWith(
          searchResults: updatedResults,
          incomingInterests: remainingIncoming,
          remainingQuota: nextRemainingQuota,
          clearSubmittingSearchUserId: true,
          mutualMatch: MutualMatchCelebration(
            partner: item.profile,
            mode: mode,
            matchId: outcome.matchId,
            journeyId: outcome.journeyId,
            conversationId: outcome.conversationId,
          ),
        );
        unawaited(loadMatches());
      } else {
        state = state.copyWith(
          searchResults: updatedResults,
          incomingInterests: remainingIncoming,
          remainingQuota: nextRemainingQuota,
          clearSubmittingSearchUserId: true,
          decisionFeedback: decision == DiscoveryDecisionType.pass
              ? DiscoveryDecisionFeedbackKind.passed
              : DiscoveryDecisionFeedbackKind.interested,
          decisionFeedbackPartnerName: item.profile.displayName,
        );
      }
      return outcome;
    } on AppFailure catch (failure) {
      state = state.copyWith(
        clearSubmittingSearchUserId: true,
        searchFailure: failure,
      );
      return null;
    }
  }

  Future<void> loadMatches() async {
    final generation = ++_matchesGeneration;
    unawaited(loadIncomingInterests());
    state = state.copyWith(
      matchesStatus: DiscoveryLoadStatus.loading,
      isLoadingMoreMatches: false,
      clearUnmatchingMatchId: true,
      clearMatchesFailure: true,
      unmatchSuccess: false,
    );

    try {
      final page = await _repository.listMatches(
        page: 1,
        limit: DiscoveryPolicy.defaultPageSize,
      );
      if (generation != _matchesGeneration) {
        return;
      }
      state = state.copyWith(
        matchesStatus: DiscoveryLoadStatus.ready,
        matches: page.items,
        matchesPagination: page.pagination,
        isLoadingMoreMatches: false,
        clearMatchesFailure: true,
      );
    } on AppFailure catch (failure) {
      if (generation != _matchesGeneration) {
        return;
      }
      state = state.copyWith(
        matchesStatus: DiscoveryLoadStatus.error,
        isLoadingMoreMatches: false,
        matchesFailure: failure,
      );
    }
  }

  Future<void> loadMoreMatches() async {
    final pagination = state.matchesPagination;
    if (state.isLoadingMoreMatches ||
        pagination == null ||
        !pagination.hasNextPage) {
      return;
    }

    final generation = _matchesGeneration;
    state = state.copyWith(
      isLoadingMoreMatches: true,
      clearMatchesFailure: true,
    );

    try {
      final nextPage = await _repository.listMatches(
        page: pagination.page + 1,
        limit: pagination.limit,
      );
      if (generation != _matchesGeneration) {
        return;
      }
      final existingIds = state.matches
          .map((MatchItem item) => item.matchId)
          .toSet();
      final merged = <MatchItem>[
        ...state.matches,
        for (final item in nextPage.items)
          if (!existingIds.contains(item.matchId)) item,
      ];
      state = state.copyWith(
        matches: merged,
        matchesPagination: nextPage.pagination,
        isLoadingMoreMatches: false,
      );
    } on AppFailure catch (failure) {
      if (generation != _matchesGeneration) {
        return;
      }
      state = state.copyWith(
        isLoadingMoreMatches: false,
        matchesFailure: failure,
      );
    }
  }

  Future<bool> unmatch(String matchId) async {
    if (state.unmatchingMatchId != null) {
      return false;
    }

    final generation = _matchesGeneration;
    state = state.copyWith(
      unmatchingMatchId: matchId,
      clearMatchesFailure: true,
      unmatchSuccess: false,
    );

    try {
      await _repository.unmatch(matchId);
      if (generation != _matchesGeneration) {
        return false;
      }
      final remaining = state.matches
          .where((MatchItem item) => item.matchId != matchId)
          .toList(growable: false);
      state = state.copyWith(
        matches: remaining,
        clearUnmatchingMatchId: true,
        unmatchSuccess: true,
        clearMatchesFailure: true,
      );
      return true;
    } on AppFailure catch (failure) {
      if (generation != _matchesGeneration) {
        return false;
      }
      state = state.copyWith(
        clearUnmatchingMatchId: true,
        unmatchSuccess: false,
        matchesFailure: failure,
      );
      return false;
    }
  }
}

final discoveryNotifierProvider =
    NotifierProvider<DiscoveryNotifier, DiscoveryState>(
  DiscoveryNotifier.new,
);
