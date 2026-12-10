import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/app_failure.dart';
import '../../data/journey_data_providers.dart';
import '../../domain/entities/journey_entities.dart';
import '../../domain/entities/journey_enums.dart';
import '../../domain/entities/journey_policy.dart';
import '../../domain/entities/journey_realtime_event.dart';
import '../../domain/repositories/journey_repository.dart';

enum JourneyLoadStatus { initial, loading, ready, error }

/// Presentation state for the 5-tier duo journey, active question, answer
/// submission, and real-time partner waiting banner (F4 — R1, R2).
class JourneyState {
  const JourneyState({
    this.status = JourneyLoadStatus.initial,
    this.isLoadingTier = false,
    this.isSubmittingAnswer = false,
    this.journey,
    this.activeTier,
    this.selectedTierNumber = JourneyPolicy.minTierNumber,
    this.currentQuestionIndex = 0,
    this.selectedOptionKey,
    this.noteDraft = '',
    this.myIdentity,
    this.pendingRevelationTier,
    this.answerSubmittedBanner = false,
    this.lockedTierAttempt,
    this.failure,
    this.actionFailure,
  });

  final JourneyLoadStatus status;
  final bool isLoadingTier;
  final bool isSubmittingAnswer;
  final JourneyDetail? journey;
  final TierDetail? activeTier;
  final int selectedTierNumber;
  final int currentQuestionIndex;
  final String? selectedOptionKey;
  final String noteDraft;
  final JourneyMyIdentity? myIdentity;
  final int? pendingRevelationTier;
  final bool answerSubmittedBanner;
  final int? lockedTierAttempt;
  final AppFailure? failure;
  final AppFailure? actionFailure;

  bool get isLoading => status == JourneyLoadStatus.loading;

  List<TierQuestion> get questions =>
      activeTier?.questions ?? const <TierQuestion>[];

  TierQuestion? get currentQuestion {
    final list = questions;
    if (currentQuestionIndex < 0 || currentQuestionIndex >= list.length) {
      return null;
    }
    return list[currentQuestionIndex];
  }

  bool get isJourneyClosed =>
      journey?.status == JourneyStatus.unmatched ||
      journey?.status == JourneyStatus.blocked;

  bool get canSubmitCurrentAnswer {
    final question = currentQuestion;
    final currentJourney = journey;
    final tier = activeTier;
    if (question == null || currentJourney == null || tier == null) {
      return false;
    }
    if (isSubmittingAnswer ||
        isJourneyClosed ||
        tier.status != TierStatus.inProgress) {
      return false;
    }
    return JourneyPolicy.canSubmitAnswer(
      question: question,
      selectedOptionKey: selectedOptionKey,
      textResponse: noteDraft,
    );
  }

  bool get hasNextUnansweredQuestion {
    final list = questions;
    for (var i = 0; i < list.length; i++) {
      if (i != currentQuestionIndex && !list[i].isAnsweredByMe) {
        return true;
      }
    }
    return false;
  }

  bool get isWaitingForPartner {
    final tier = activeTier;
    if (tier == null || isJourneyClosed) {
      return false;
    }
    return !tier.isRevealed && tier.status != TierStatus.completed;
  }

  JourneyState copyWith({
    JourneyLoadStatus? status,
    bool? isLoadingTier,
    bool? isSubmittingAnswer,
    JourneyDetail? journey,
    bool clearJourney = false,
    TierDetail? activeTier,
    bool clearActiveTier = false,
    int? selectedTierNumber,
    int? currentQuestionIndex,
    String? selectedOptionKey,
    bool clearSelectedOptionKey = false,
    String? noteDraft,
    JourneyMyIdentity? myIdentity,
    bool clearMyIdentity = false,
    int? pendingRevelationTier,
    bool clearPendingRevelationTier = false,
    bool? answerSubmittedBanner,
    int? lockedTierAttempt,
    bool clearLockedTierAttempt = false,
    AppFailure? failure,
    bool clearFailure = false,
    AppFailure? actionFailure,
    bool clearActionFailure = false,
  }) {
    return JourneyState(
      status: status ?? this.status,
      isLoadingTier: isLoadingTier ?? this.isLoadingTier,
      isSubmittingAnswer: isSubmittingAnswer ?? this.isSubmittingAnswer,
      journey: clearJourney ? null : (journey ?? this.journey),
      activeTier: clearActiveTier ? null : (activeTier ?? this.activeTier),
      selectedTierNumber: selectedTierNumber ?? this.selectedTierNumber,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      selectedOptionKey: clearSelectedOptionKey
          ? null
          : (selectedOptionKey ?? this.selectedOptionKey),
      noteDraft: noteDraft ?? this.noteDraft,
      myIdentity: clearMyIdentity ? null : (myIdentity ?? this.myIdentity),
      pendingRevelationTier: clearPendingRevelationTier
          ? null
          : (pendingRevelationTier ?? this.pendingRevelationTier),
      answerSubmittedBanner:
          answerSubmittedBanner ?? this.answerSubmittedBanner,
      lockedTierAttempt: clearLockedTierAttempt
          ? null
          : (lockedTierAttempt ?? this.lockedTierAttempt),
      failure: clearFailure ? null : (failure ?? this.failure),
      actionFailure:
          clearActionFailure ? null : (actionFailure ?? this.actionFailure),
    );
  }
}

/// Manages loading a duo journey, navigating unlocked tiers, submitting
/// answers, and listening to real-time WebSocket updates without ever exposing
/// partner answers (R1, R2).
class JourneyNotifier extends Notifier<JourneyState> {
  JourneyRepository get _repository => ref.read(journeyRepositoryProvider);

  StreamSubscription<JourneyRealtimeEvent>? _realtimeSubscription;
  String? _subscribedJourneyId;
  int _loadGeneration = 0;
  int? _lastTriggeredRevelationTier;

  @override
  JourneyState build() {
    ref.onDispose(() {
      unawaited(_teardownRealtime());
    });
    return const JourneyState();
  }

  void clearFeedback() {
    state = state.copyWith(
      clearActionFailure: true,
      clearLockedTierAttempt: true,
      answerSubmittedBanner: false,
    );
  }

  void consumePendingRevelationNavigation() {
    final tier = state.pendingRevelationTier;
    if (tier != null) {
      _lastTriggeredRevelationTier = tier;
    }
    state = state.copyWith(clearPendingRevelationTier: true);
  }

  Future<JourneyMyIdentity?> _safeLoadMyIdentity() async {
    try {
      return await _repository.getMyIdentity();
    } on AppFailure {
      return state.myIdentity;
    }
  }

  Future<void> loadJourney(
    String journeyId, {
    int? initialTierNumber,
  }) async {
    final generation = ++_loadGeneration;
    _lastTriggeredRevelationTier = null;
    final isSwitchingJourney =
        state.journey != null && state.journey!.journeyId != journeyId;

    state = state.copyWith(
      status: JourneyLoadStatus.loading,
      isLoadingTier: false,
      isSubmittingAnswer: false,
      clearJourney: isSwitchingJourney,
      clearActiveTier: isSwitchingJourney,
      clearSelectedOptionKey: isSwitchingJourney,
      noteDraft: isSwitchingJourney ? '' : state.noteDraft,
      clearPendingRevelationTier: true,
      clearFailure: true,
      clearActionFailure: true,
      clearLockedTierAttempt: true,
      answerSubmittedBanner: false,
    );

    if (isSwitchingJourney ||
        (_subscribedJourneyId != null && _subscribedJourneyId != journeyId)) {
      await _teardownRealtime();
      if (generation != _loadGeneration) {
        return;
      }
    }

    try {
      final journeyFuture = _repository.getJourneyDetail(journeyId);
      final identityFuture = _safeLoadMyIdentity();

      final journey = await journeyFuture;
      final identity = await identityFuture;

      if (generation != _loadGeneration) {
        return;
      }

      final requestedTier = JourneyPolicy.clampTierNumber(
        initialTierNumber ?? journey.currentTierNumber,
        totalTiers: journey.totalTiers,
      );

      TierDetail tierDetail;
      AppFailure? lockedFailure;
      int? lockedAttempt;

      try {
        tierDetail = await _repository.getTierDetail(
          journeyId: journeyId,
          tierNumber: requestedTier,
        );
      } on ApiFailure catch (failure) {
        if (generation != _loadGeneration) {
          return;
        }
        if (failure.code == ApiErrorCode.tierLocked &&
            requestedTier != journey.currentTierNumber) {
          lockedFailure = failure;
          lockedAttempt = requestedTier;
          tierDetail = await _repository.getTierDetail(
            journeyId: journeyId,
            tierNumber: journey.currentTierNumber,
          );
        } else {
          rethrow;
        }
      }

      if (generation != _loadGeneration) {
        return;
      }

      final initialQuestionIndex = JourneyPolicy.firstUnansweredQuestionIndex(
        tierDetail.questions,
      );
      final initialQuestion = tierDetail.questions.isEmpty
          ? null
          : tierDetail.questions[initialQuestionIndex];

      state = state.copyWith(
        status: JourneyLoadStatus.ready,
        isLoadingTier: false,
        journey: journey,
        activeTier: tierDetail,
        selectedTierNumber: tierDetail.tierNumber,
        currentQuestionIndex: initialQuestionIndex,
        selectedOptionKey: initialQuestion?.myAnswer?.selectedOptionKey,
        clearSelectedOptionKey:
            initialQuestion?.myAnswer?.selectedOptionKey == null,
        noteDraft: initialQuestion?.myAnswer?.textResponse ?? '',
        myIdentity: identity,
        clearMyIdentity: identity == null,
        actionFailure: lockedFailure,
        clearActionFailure: lockedFailure == null,
        lockedTierAttempt: lockedAttempt,
        clearLockedTierAttempt: lockedAttempt == null,
        clearFailure: true,
      );

      await _attachRealtime(journeyId);
    } on AppFailure catch (failure) {
      if (generation != _loadGeneration) {
        return;
      }
      state = state.copyWith(
        status: JourneyLoadStatus.error,
        isLoadingTier: false,
        failure: failure,
      );
    }
  }

  Future<void> selectTier(int tierNumber) async {
    final currentJourney = state.journey;
    if (currentJourney == null || state.isLoadingTier) {
      return;
    }

    final clampedTier = JourneyPolicy.clampTierNumber(
      tierNumber,
      totalTiers: currentJourney.totalTiers,
    );
    final generation = _loadGeneration;

    state = state.copyWith(
      isLoadingTier: true,
      clearActionFailure: true,
      clearLockedTierAttempt: true,
      answerSubmittedBanner: false,
    );

    try {
      final tierDetail = await _repository.getTierDetail(
        journeyId: currentJourney.journeyId,
        tierNumber: clampedTier,
      );

      if (generation != _loadGeneration) {
        return;
      }

      final firstIndex = JourneyPolicy.firstUnansweredQuestionIndex(
        tierDetail.questions,
      );
      final firstQuestion =
          tierDetail.questions.isEmpty ? null : tierDetail.questions[firstIndex];

      state = state.copyWith(
        isLoadingTier: false,
        activeTier: tierDetail,
        selectedTierNumber: tierDetail.tierNumber,
        currentQuestionIndex: firstIndex,
        selectedOptionKey: firstQuestion?.myAnswer?.selectedOptionKey,
        clearSelectedOptionKey:
            firstQuestion?.myAnswer?.selectedOptionKey == null,
        noteDraft: firstQuestion?.myAnswer?.textResponse ?? '',
        clearActionFailure: true,
        clearLockedTierAttempt: true,
      );
    } on ApiFailure catch (failure) {
      if (generation != _loadGeneration) {
        return;
      }
      final isLocked = failure.code == ApiErrorCode.tierLocked;
      final isDailyLimit = failure.code == ApiErrorCode.dailyTierLimitReached;
      state = state.copyWith(
        isLoadingTier: false,
        journey: isDailyLimit
            ? currentJourney.copyWith(dailyLimitReached: true)
            : currentJourney,
        actionFailure: failure,
        lockedTierAttempt: isLocked ? clampedTier : null,
        clearLockedTierAttempt: !isLocked,
      );
    } on AppFailure catch (failure) {
      if (generation != _loadGeneration) {
        return;
      }
      state = state.copyWith(
        isLoadingTier: false,
        actionFailure: failure,
      );
    }
  }

  void selectQuestionIndex(int index) {
    final questions = state.questions;
    if (index < 0 || index >= questions.length) {
      return;
    }
    final target = questions[index];
    state = state.copyWith(
      currentQuestionIndex: index,
      selectedOptionKey: target.myAnswer?.selectedOptionKey,
      clearSelectedOptionKey: target.myAnswer?.selectedOptionKey == null,
      noteDraft: target.myAnswer?.textResponse ?? '',
      clearActionFailure: true,
      clearLockedTierAttempt: true,
      answerSubmittedBanner: false,
    );
  }

  void nextQuestion() {
    if (state.currentQuestionIndex + 1 < state.questions.length) {
      selectQuestionIndex(state.currentQuestionIndex + 1);
    }
  }

  void previousQuestion() {
    if (state.currentQuestionIndex - 1 >= 0) {
      selectQuestionIndex(state.currentQuestionIndex - 1);
    }
  }

  void goToNextUnansweredQuestion() {
    final questions = state.questions;
    if (questions.isEmpty) {
      return;
    }
    for (var i = state.currentQuestionIndex + 1; i < questions.length; i++) {
      if (!questions[i].isAnsweredByMe) {
        selectQuestionIndex(i);
        return;
      }
    }
    for (var i = 0; i < state.currentQuestionIndex; i++) {
      if (!questions[i].isAnsweredByMe) {
        selectQuestionIndex(i);
        return;
      }
    }
  }

  void selectOption(String optionKey) {
    final question = state.currentQuestion;
    final tier = state.activeTier;
    if (question == null ||
        tier == null ||
        question.isAnsweredByMe ||
        tier.status != TierStatus.inProgress ||
        state.isJourneyClosed) {
      return;
    }
    state = state.copyWith(
      selectedOptionKey: optionKey,
      clearActionFailure: true,
      clearLockedTierAttempt: true,
      answerSubmittedBanner: false,
    );
  }

  void updateNoteDraft(String value) {
    final question = state.currentQuestion;
    final tier = state.activeTier;
    if (question == null ||
        tier == null ||
        question.isAnsweredByMe ||
        tier.status != TierStatus.inProgress ||
        state.isJourneyClosed) {
      return;
    }
    state = state.copyWith(
      noteDraft: value,
      clearActionFailure: true,
      clearLockedTierAttempt: true,
      answerSubmittedBanner: false,
    );
  }

  Future<SubmitAnswerOutcome?> submitCurrentAnswer() async {
    final currentJourney = state.journey;
    final tier = state.activeTier;
    final question = state.currentQuestion;
    if (currentJourney == null ||
        tier == null ||
        question == null ||
        !state.canSubmitCurrentAnswer) {
      return null;
    }

    final generation = _loadGeneration;
    final input = JourneyPolicy.buildSubmitInput(
      journeyId: currentJourney.journeyId,
      tierNumber: tier.tierNumber,
      question: question,
      selectedOptionKey: state.selectedOptionKey,
      textResponse: state.noteDraft,
    );

    state = state.copyWith(
      isSubmittingAnswer: true,
      clearActionFailure: true,
      clearLockedTierAttempt: true,
      answerSubmittedBanner: false,
    );

    try {
      final outcome = await _repository.submitAnswer(input);
      if (generation != _loadGeneration) {
        return null;
      }

      final updatedQuestions = tier.questions
          .map(
            (TierQuestion item) =>
                item.journeyQuestionId == question.journeyQuestionId
                    ? item.copyWith(myAnswer: outcome.myAnswer)
                    : item,
          )
          .toList(growable: false);

      final updatedTier = tier.copyWith(
        status: outcome.tierStatus,
        isRevealed: outcome.justRevealed || tier.isRevealed,
        myAnsweredCount: outcome.myAnsweredCount,
        totalQuestions: outcome.totalQuestions,
        questions: updatedQuestions,
      );

      final updatedJourney = _applyTierOutcomeToJourney(
        journey: currentJourney,
        tierNumber: outcome.tierNumber,
        tierStatus: outcome.tierStatus,
        myAnsweredCount: outcome.myAnsweredCount,
        justRevealed: outcome.justRevealed,
        nextTierUnlocked: outcome.nextTierUnlocked,
        unlockedTierNumber: outcome.unlockedTierNumber,
        nextTierAvailableAt: outcome.nextTierAvailableAt,
      );

      final shouldRedirect = outcome.justRevealed &&
          _lastTriggeredRevelationTier != outcome.tierNumber;

      state = state.copyWith(
        isSubmittingAnswer: false,
        journey: updatedJourney,
        activeTier: updatedTier,
        pendingRevelationTier: shouldRedirect ? outcome.tierNumber : null,
        clearPendingRevelationTier: !shouldRedirect,
        answerSubmittedBanner: !outcome.justRevealed,
        clearActionFailure: true,
        clearLockedTierAttempt: true,
      );

      if (!outcome.justRevealed) {
        final nextUnanswered = JourneyPolicy.firstUnansweredQuestionIndex(
          updatedQuestions,
        );
        if (nextUnanswered != state.currentQuestionIndex &&
            !updatedQuestions[nextUnanswered].isAnsweredByMe) {
          selectQuestionIndex(nextUnanswered);
          state = state.copyWith(answerSubmittedBanner: true);
        }
      }

      return outcome;
    } on ApiFailure catch (failure) {
      if (generation != _loadGeneration) {
        return null;
      }
      final isLocked = failure.code == ApiErrorCode.tierLocked;
      state = state.copyWith(
        isSubmittingAnswer: false,
        actionFailure: failure,
        lockedTierAttempt: isLocked ? tier.tierNumber : null,
        clearLockedTierAttempt: !isLocked,
      );
      return null;
    } on AppFailure catch (failure) {
      if (generation != _loadGeneration) {
        return null;
      }
      state = state.copyWith(
        isSubmittingAnswer: false,
        actionFailure: failure,
      );
      return null;
    }
  }

  Future<void> _attachRealtime(String journeyId) async {
    if (_subscribedJourneyId != null && _subscribedJourneyId != journeyId) {
      await _teardownRealtime();
    }
    _subscribedJourneyId = journeyId;
    await _realtimeSubscription?.cancel();
    _realtimeSubscription = _repository
        .watchJourneyEvents(journeyId)
        .listen(_onRealtimeEvent);
    await _repository.subscribeToJourney(journeyId);
  }

  Future<void> _teardownRealtime() async {
    final activeId = _subscribedJourneyId;
    _subscribedJourneyId = null;
    await _realtimeSubscription?.cancel();
    _realtimeSubscription = null;
    if (activeId != null) {
      try {
        await _repository.unsubscribeFromJourney(activeId);
      } on Object {
        // Ignore cleanup errors during dispose.
      }
    }
  }

  void _onRealtimeEvent(JourneyRealtimeEvent event) {
    final currentJourney = state.journey;
    if (currentJourney == null || event.journeyId != currentJourney.journeyId) {
      return;
    }

    switch (event) {
      case PartnerAnsweredRealtimeEvent():
        final updatedBadges = currentJourney.tiers
            .map(
              (JourneyTierBadge badge) => badge.tierNumber == event.tierNumber
                  ? badge.copyWith(
                      partnerAnsweredCount: event.actorAnsweredCount,
                    )
                  : badge,
            )
            .toList(growable: false);

        final currentTier = state.activeTier;
        final updatedActiveTier =
            currentTier != null && currentTier.tierNumber == event.tierNumber
                ? currentTier.copyWith(
                    partnerAnsweredCount: event.actorAnsweredCount,
                    totalQuestions: event.totalQuestions,
                  )
                : currentTier;

        state = state.copyWith(
          journey: currentJourney.copyWith(tiers: updatedBadges),
          activeTier: updatedActiveTier,
        );

      case TierRevealedRealtimeEvent():
        final updatedJourney = _applyTierOutcomeToJourney(
          journey: currentJourney,
          tierNumber: event.tierNumber,
          tierStatus: TierStatus.completed,
          justRevealed: true,
          nextTierUnlocked: event.unlockedTierNumber != null,
          unlockedTierNumber: event.unlockedTierNumber,
          journeyCompleted: event.journeyCompleted,
        );

        final currentTier = state.activeTier;
        final updatedActiveTier =
            currentTier != null && currentTier.tierNumber == event.tierNumber
                ? currentTier.copyWith(
                    status: TierStatus.completed,
                    isRevealed: true,
                    partnerAnsweredCount: currentTier.totalQuestions,
                    summaryAvailable:
                        event.summaryStatus == JourneySummaryStatus.ready,
                  )
                : currentTier;

        final shouldRedirect = _lastTriggeredRevelationTier != event.tierNumber;

        state = state.copyWith(
          journey: updatedJourney,
          activeTier: updatedActiveTier,
          pendingRevelationTier: shouldRedirect ? event.tierNumber : null,
          clearPendingRevelationTier: !shouldRedirect,
          answerSubmittedBanner: false,
        );

      case JourneyStatusChangedRealtimeEvent():
        state = state.copyWith(
          journey: currentJourney.copyWith(status: event.status),
        );
    }
  }

  JourneyDetail _applyTierOutcomeToJourney({
    required JourneyDetail journey,
    required int tierNumber,
    required TierStatus tierStatus,
    int? myAnsweredCount,
    bool justRevealed = false,
    bool nextTierUnlocked = false,
    int? unlockedTierNumber,
    bool journeyCompleted = false,
    DateTime? nextTierAvailableAt,
  }) {
    final updatedTiers = journey.tiers.map((JourneyTierBadge badge) {
      if (badge.tierNumber == tierNumber) {
        return badge.copyWith(
          status: tierStatus,
          myAnsweredCount: myAnsweredCount ?? badge.myAnsweredCount,
          partnerAnsweredCount:
              justRevealed ? badge.questionsCount : badge.partnerAnsweredCount,
          isRevealed: justRevealed || badge.isRevealed,
        );
      }
      if (nextTierUnlocked &&
          unlockedTierNumber != null &&
          badge.tierNumber == unlockedTierNumber &&
          badge.status == TierStatus.locked) {
        return badge.copyWith(status: TierStatus.inProgress);
      }
      return badge;
    }).toList(growable: false);

    final nextCurrentTier = nextTierUnlocked && unlockedTierNumber != null
        ? unlockedTierNumber
        : journey.currentTierNumber;

    final nextJourneyStatus = journeyCompleted ||
            (justRevealed &&
                !nextTierUnlocked &&
                tierNumber >= journey.totalTiers)
        ? JourneyStatus.completed
        : journey.status;

    final nextCompletedToday = justRevealed
        ? (journey.dailyTiersCompletedCount + 1).clamp(0, journey.dailyTierLimit)
        : journey.dailyTiersCompletedCount;
    final limitReached =
        nextTierAvailableAt != null ? true : journey.dailyLimitReached;

    return journey.copyWith(
      tiers: updatedTiers,
      currentTierNumber: nextCurrentTier,
      status: nextJourneyStatus,
      dailyTiersCompletedCount: nextCompletedToday,
      dailyLimitReached: limitReached,
      nextTierAvailableAt: nextTierAvailableAt,
    );
  }
}

final journeyNotifierProvider =
    NotifierProvider<JourneyNotifier, JourneyState>(
  JourneyNotifier.new,
);
