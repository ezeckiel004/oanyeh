import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/app_failure.dart';
import '../../data/revelation_data_providers.dart';
import '../../domain/entities/revelation_entities.dart';
import '../../domain/entities/revelation_enums.dart';
import '../../domain/entities/revelation_policy.dart';
import '../../domain/entities/revelation_realtime_event.dart';
import '../../domain/repositories/revelation_repository.dart';

enum RevelationLoadStatus { initial, loading, ready, notRevealed, error }

/// Presentation state for tier revelation cards, summary ring, explore chips,
/// and next-tier progression (F5 — R1, R2, R5, D3).
class RevelationState {
  const RevelationState({
    this.status = RevelationLoadStatus.initial,
    this.journeyId = '',
    this.tierNumber = RevelationPolicy.minTierNumber,
    this.revelation,
    this.summary,
    this.participants,
    this.isRefreshingSummary = false,
    this.journeyStatus = RevelationJourneyStatus.active,
    this.failure,
    this.summaryFailure,
  });

  final RevelationLoadStatus status;
  final String journeyId;
  final int tierNumber;
  final TierRevelation? revelation;
  final TierSummary? summary;
  final RevelationParticipants? participants;
  final bool isRefreshingSummary;
  final RevelationJourneyStatus journeyStatus;
  final AppFailure? failure;
  final AppFailure? summaryFailure;

  bool get isLoading => status == RevelationLoadStatus.loading;

  bool get isJourneyClosed =>
      journeyStatus == RevelationJourneyStatus.unmatched ||
      journeyStatus == RevelationJourneyStatus.blocked;

  bool get canAdvanceToNextTier => RevelationPolicy.canAdvanceToNextTier(
        revelation,
        journeyStatus: journeyStatus,
      );

  bool get isFinalTierCompleted =>
      RevelationPolicy.isFinalTierCompleted(revelation);

  int get nextTierNumber => revelation == null
      ? tierNumber + 1
      : RevelationPolicy.resolveNextTierNumber(revelation!);

  RevelationState copyWith({
    RevelationLoadStatus? status,
    String? journeyId,
    int? tierNumber,
    TierRevelation? revelation,
    bool clearRevelation = false,
    TierSummary? summary,
    bool clearSummary = false,
    RevelationParticipants? participants,
    bool clearParticipants = false,
    bool? isRefreshingSummary,
    RevelationJourneyStatus? journeyStatus,
    AppFailure? failure,
    bool clearFailure = false,
    AppFailure? summaryFailure,
    bool clearSummaryFailure = false,
  }) {
    return RevelationState(
      status: status ?? this.status,
      journeyId: journeyId ?? this.journeyId,
      tierNumber: tierNumber ?? this.tierNumber,
      revelation: clearRevelation ? null : (revelation ?? this.revelation),
      summary: clearSummary ? null : (summary ?? this.summary),
      participants:
          clearParticipants ? null : (participants ?? this.participants),
      isRefreshingSummary: isRefreshingSummary ?? this.isRefreshingSummary,
      journeyStatus: journeyStatus ?? this.journeyStatus,
      failure: clearFailure ? null : (failure ?? this.failure),
      summaryFailure:
          clearSummaryFailure ? null : (summaryFailure ?? this.summaryFailure),
    );
  }
}

/// Manages loading revealed answers, tier summary (including `PENDING -> READY`
/// via WebSocket `journey.summary_ready` and gentle fallback polling), and
/// `403 TIER_NOT_REVEALED` isolation (R1, R2, R5, D3).
class RevelationNotifier extends AutoDisposeNotifier<RevelationState> {
  static const Duration summaryPollInterval = Duration(seconds: 4);
  static const int maxSummaryPolls = 15;

  RevelationRepository get _repository => ref.read(revelationRepositoryProvider);

  StreamSubscription<RevelationRealtimeEvent>? _realtimeSubscription;
  Timer? _summaryPollTimer;
  String? _subscribedJourneyId;
  int _loadGeneration = 0;
  int _pollCount = 0;
  bool _queuedSummaryRefresh = false;
  bool _enableSummaryPolling = true;
  bool _disposed = false;

  @override
  RevelationState build() {
    _disposed = false;
    ref.onDispose(() {
      _disposed = true;
      _queuedSummaryRefresh = false;
      _stopPolling();
      unawaited(_teardownRealtime());
    });
    return const RevelationState();
  }

  Future<void> loadRevelation({
    required String journeyId,
    required int tierNumber,
    bool enableSummaryPolling = true,
  }) async {
    final normalizedTier = RevelationPolicy.clampTierNumber(tierNumber);
    final generation = ++_loadGeneration;
    final isSwitchingContext =
        state.journeyId != journeyId || state.tierNumber != normalizedTier;
    final isSwitchingJourney =
        state.journeyId.isNotEmpty && state.journeyId != journeyId;

    _enableSummaryPolling = enableSummaryPolling;
    _queuedSummaryRefresh = false;
    _stopPolling();

    state = state.copyWith(
      status: RevelationLoadStatus.loading,
      journeyId: journeyId,
      tierNumber: normalizedTier,
      clearRevelation: isSwitchingContext,
      clearSummary: isSwitchingContext,
      clearParticipants: isSwitchingJourney,
      isRefreshingSummary: false,
      journeyStatus: isSwitchingJourney
          ? RevelationJourneyStatus.active
          : state.journeyStatus,
      clearFailure: true,
      clearSummaryFailure: true,
    );

    if (isSwitchingJourney ||
        (_subscribedJourneyId != null && _subscribedJourneyId != journeyId)) {
      await _teardownRealtime();
      if (_disposed || generation != _loadGeneration) {
        return;
      }
    }

    try {
      final revelationFuture = _repository.getTierRevelation(
        journeyId: journeyId,
        tierNumber: normalizedTier,
      );
      final participantsFuture = _safeLoadParticipants(journeyId);

      final revelation = await revelationFuture;
      final participants = await participantsFuture;

      if (_disposed || generation != _loadGeneration) {
        return;
      }

      TierSummary? summary;
      AppFailure? summaryError;

      try {
        summary = await _repository.getTierSummary(
          journeyId: journeyId,
          tierNumber: normalizedTier,
        );
      } on ApiFailure catch (failure) {
        if (_disposed || generation != _loadGeneration) {
          return;
        }
        if (failure.code == ApiErrorCode.tierNotRevealed) {
          state = state.copyWith(
            status: RevelationLoadStatus.notRevealed,
            clearRevelation: true,
            clearSummary: true,
            failure: failure,
            clearSummaryFailure: true,
          );
          return;
        }
        summaryError = failure;
      } on AppFailure catch (failure) {
        if (_disposed || generation != _loadGeneration) {
          return;
        }
        summaryError = failure;
      }

      if (_disposed || generation != _loadGeneration) {
        return;
      }

      final resolvedJourneyStatus =
          participants?.journeyStatus ?? RevelationJourneyStatus.active;

      state = state.copyWith(
        status: RevelationLoadStatus.ready,
        revelation: revelation,
        summary: summary,
        clearSummary: summary == null,
        participants: participants,
        clearParticipants: participants == null,
        journeyStatus: resolvedJourneyStatus,
        clearFailure: true,
        summaryFailure: summaryError,
        clearSummaryFailure: summaryError == null,
      );

      await _attachRealtime(journeyId);
      if (_disposed || generation != _loadGeneration) {
        return;
      }

      if (_enableSummaryPolling && RevelationPolicy.isSummaryPending(summary)) {
        _startPolling(
          journeyId: journeyId,
          tierNumber: normalizedTier,
          generation: generation,
        );
      }
    } on ApiFailure catch (failure) {
      if (_disposed || generation != _loadGeneration) {
        return;
      }
      if (failure.code == ApiErrorCode.tierNotRevealed) {
        state = state.copyWith(
          status: RevelationLoadStatus.notRevealed,
          clearRevelation: true,
          clearSummary: true,
          failure: failure,
          clearSummaryFailure: true,
        );
        return;
      }
      state = state.copyWith(
        status: RevelationLoadStatus.error,
        failure: failure,
      );
    } on AppFailure catch (failure) {
      if (_disposed || generation != _loadGeneration) {
        return;
      }
      state = state.copyWith(
        status: RevelationLoadStatus.error,
        failure: failure,
      );
    }
  }

  Future<void> refreshSummary() async {
    final targetJourneyId = state.journeyId;
    final targetTierNumber = state.tierNumber;
    if (_disposed ||
        targetJourneyId.isEmpty ||
        state.status != RevelationLoadStatus.ready) {
      return;
    }

    if (state.isRefreshingSummary) {
      _queuedSummaryRefresh = true;
      return;
    }

    final generation = _loadGeneration;
    _queuedSummaryRefresh = false;
    state = state.copyWith(
      isRefreshingSummary: true,
      clearSummaryFailure: true,
    );

    try {
      final summary = await _repository.getTierSummary(
        journeyId: targetJourneyId,
        tierNumber: targetTierNumber,
      );
      if (_disposed ||
          generation != _loadGeneration ||
          state.journeyId != targetJourneyId ||
          state.tierNumber != targetTierNumber) {
        _queuedSummaryRefresh = false;
        return;
      }

      state = state.copyWith(
        summary: summary,
        isRefreshingSummary: false,
        clearSummaryFailure: true,
      );

      if (_queuedSummaryRefresh) {
        _queuedSummaryRefresh = false;
        await refreshSummary();
        return;
      }

      if (!RevelationPolicy.isSummaryPending(summary)) {
        _stopPolling();
      } else if (_enableSummaryPolling && _summaryPollTimer == null) {
        _startPolling(
          journeyId: targetJourneyId,
          tierNumber: targetTierNumber,
          generation: generation,
        );
      }
    } on ApiFailure catch (failure) {
      if (_disposed ||
          generation != _loadGeneration ||
          state.journeyId != targetJourneyId ||
          state.tierNumber != targetTierNumber) {
        _queuedSummaryRefresh = false;
        return;
      }
      if (failure.code == ApiErrorCode.tierNotRevealed) {
        _queuedSummaryRefresh = false;
        _stopPolling();
        state = state.copyWith(
          status: RevelationLoadStatus.notRevealed,
          clearRevelation: true,
          clearSummary: true,
          isRefreshingSummary: false,
          failure: failure,
          clearSummaryFailure: true,
        );
        return;
      }
      state = state.copyWith(
        isRefreshingSummary: false,
        summaryFailure: failure,
      );
      if (_queuedSummaryRefresh) {
        _queuedSummaryRefresh = false;
        await refreshSummary();
      }
    } on AppFailure catch (failure) {
      if (_disposed ||
          generation != _loadGeneration ||
          state.journeyId != targetJourneyId ||
          state.tierNumber != targetTierNumber) {
        _queuedSummaryRefresh = false;
        return;
      }
      state = state.copyWith(
        isRefreshingSummary: false,
        summaryFailure: failure,
      );
      if (_queuedSummaryRefresh) {
        _queuedSummaryRefresh = false;
        await refreshSummary();
      }
    }
  }

  Future<RevelationParticipants?> _safeLoadParticipants(
    String journeyId,
  ) async {
    try {
      return await _repository.getParticipants(journeyId);
    } on AppFailure {
      return state.journeyId == journeyId ? state.participants : null;
    }
  }

  void _startPolling({
    required String journeyId,
    required int tierNumber,
    required int generation,
  }) {
    _stopPolling();
    _pollCount = 0;
    _summaryPollTimer = Timer.periodic(summaryPollInterval, (Timer timer) {
      if (_disposed ||
          generation != _loadGeneration ||
          state.journeyId != journeyId ||
          state.tierNumber != tierNumber ||
          !RevelationPolicy.isSummaryPending(state.summary) ||
          _pollCount >= maxSummaryPolls) {
        _stopPolling();
        return;
      }
      _pollCount++;
      unawaited(refreshSummary());
    });
  }

  void _stopPolling() {
    _summaryPollTimer?.cancel();
    _summaryPollTimer = null;
    _pollCount = 0;
  }

  Future<void> _attachRealtime(String journeyId) async {
    if (_disposed) {
      return;
    }
    if (_subscribedJourneyId == journeyId && _realtimeSubscription != null) {
      return;
    }
    if (_subscribedJourneyId != null && _subscribedJourneyId != journeyId) {
      await _teardownRealtime();
    }
    if (_disposed) {
      return;
    }
    _subscribedJourneyId = journeyId;
    await _realtimeSubscription?.cancel();
    _realtimeSubscription = _repository
        .watchRevelationEvents(journeyId)
        .listen(_onRealtimeEvent);
    await _repository.subscribeToJourney(journeyId);
  }

  /// Stops active summary polling and unsubscribes from journey WebSocket
  /// events immediately when the owning page is disposed.
  void stopSession() {
    _loadGeneration++;
    _queuedSummaryRefresh = false;
    _stopPolling();
    unawaited(_teardownRealtime());
  }

  Future<void> _teardownRealtime() async {
    final activeId = _subscribedJourneyId;
    _subscribedJourneyId = null;
    final sub = _realtimeSubscription;
    _realtimeSubscription = null;
    if (activeId != null) {
      try {
        await _repository.unsubscribeFromJourney(activeId);
      } on Object {
        // Ignore cleanup errors during dispose or switch.
      }
    }
    await sub?.cancel();
  }

  void _onRealtimeEvent(RevelationRealtimeEvent event) {
    if (_disposed ||
        event.journeyId != state.journeyId ||
        state.journeyId.isEmpty) {
      return;
    }

    switch (event) {
      case SummaryReadyRealtimeEvent():
        if (event.tierNumber == state.tierNumber) {
          unawaited(refreshSummary());
        }
      case RevelationStatusChangedRealtimeEvent():
        state = state.copyWith(journeyStatus: event.status);
    }
  }
}

final revelationNotifierProvider =
    NotifierProvider.autoDispose<RevelationNotifier, RevelationState>(
  RevelationNotifier.new,
);
