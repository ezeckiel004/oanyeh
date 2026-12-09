import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/revelation/data/revelation_data_providers.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_entities.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_enums.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_realtime_event.dart';
import 'package:oanyeh/features/revelation/domain/repositories/revelation_repository.dart';
import 'package:oanyeh/features/revelation/presentation/providers/revelation_notifier.dart';

class FakeRevelationRepository implements RevelationRepository {
  TierRevelation? revelationResult;
  TierSummary? summaryResult;
  RevelationParticipants? participantsResult = const RevelationParticipants(
    myDisplayName: 'Sarah',
    partnerDisplayName: 'David',
    journeyStatus: RevelationJourneyStatus.active,
  );

  Future<TierRevelation> Function(String journeyId, int tierNumber)?
      customGetTierRevelation;
  Future<TierSummary> Function(String journeyId, int tierNumber)?
      customGetTierSummary;

  AppFailure? nextRevelationError;
  AppFailure? nextSummaryError;
  AppFailure? nextParticipantsError;

  final StreamController<RevelationRealtimeEvent> realtimeController =
      StreamController<RevelationRealtimeEvent>.broadcast();

  int getRevelationCalls = 0;
  int getSummaryCalls = 0;
  final List<String> subscribedJourneys = <String>[];
  final List<String> unsubscribedJourneys = <String>[];

  @override
  Future<TierRevelation> getTierRevelation({
    required String journeyId,
    required int tierNumber,
  }) async {
    getRevelationCalls++;
    if (customGetTierRevelation != null) {
      return customGetTierRevelation!(journeyId, tierNumber);
    }
    if (nextRevelationError != null) {
      throw nextRevelationError!;
    }
    return revelationResult ??
        makeTierRevelation(journeyId: journeyId, tierNumber: tierNumber);
  }

  @override
  Future<TierSummary> getTierSummary({
    required String journeyId,
    required int tierNumber,
  }) async {
    getSummaryCalls++;
    if (customGetTierSummary != null) {
      return customGetTierSummary!(journeyId, tierNumber);
    }
    if (nextSummaryError != null) {
      throw nextSummaryError!;
    }
    return summaryResult ??
        makeTierSummary(journeyId: journeyId, tierNumber: tierNumber);
  }

  @override
  Future<RevelationParticipants?> getParticipants(String journeyId) async {
    if (nextParticipantsError != null) {
      throw nextParticipantsError!;
    }
    return participantsResult;
  }

  @override
  Future<void> subscribeToJourney(String journeyId) async {
    subscribedJourneys.add(journeyId);
  }

  @override
  Future<void> unsubscribeFromJourney(String journeyId) async {
    unsubscribedJourneys.add(journeyId);
  }

  @override
  Stream<RevelationRealtimeEvent> watchRevelationEvents(String journeyId) {
    return realtimeController.stream.where(
      (RevelationRealtimeEvent event) => event.journeyId == journeyId,
    );
  }

  Future<void> dispose() async {
    await realtimeController.close();
  }
}

TierRevelation makeTierRevelation({
  String journeyId = 'journey-1',
  int tierNumber = 3,
  int totalTiers = 5,
  bool nextTierUnlocked = true,
  int? nextTierNumber,
  List<RevealedQuestionPair>? items,
}) {
  final defaultItems = items ??
      <RevealedQuestionPair>[
        RevealedQuestionPair(
          journeyQuestionId: 'jq-1',
          orderIndex: 1,
          category: RevelationQuestionCategory.coreValues,
          promptText:
              'Qu\'est-ce qui compte le plus pour toi dans un engagement durable ?',
          myAnswer: RevealedAnswer(
            answerId: 'my-1',
            selectedOptionKey: 'communication',
            selectedOptionLabel: 'Communication',
            textResponse:
                'La communication, pour qu\'on ne se taise jamais sur l\'essentiel.',
            submittedAt: DateTime.utc(2026, 11, 28, 10, 15),
          ),
          partnerAnswer: RevealedAnswer(
            answerId: 'partner-1',
            selectedOptionKey: 'respect',
            selectedOptionLabel: 'Respect',
            textResponse:
                'Le respect : on peut tout se dire quand il est là.',
            submittedAt: DateTime.utc(2026, 11, 28, 10, 25),
          ),
        ),
      ];

  return TierRevelation(
    journeyId: journeyId,
    tierNumber: tierNumber,
    totalTiers: totalTiers,
    revealedAt: DateTime.utc(2026, 11, 28, 10, 33),
    nextTierUnlocked: nextTierUnlocked,
    nextTierNumber: nextTierNumber ?? (nextTierUnlocked ? tierNumber + 1 : null),
    items: defaultItems,
  );
}

TierSummary makeTierSummary({
  String journeyId = 'journey-1',
  int tierNumber = 3,
  RevelationSummaryStatus status = RevelationSummaryStatus.ready,
  RevelationSummarySource source = RevelationSummarySource.aiExternal,
  String? headline = 'Beaucoup en commun',
  String? summaryText =
      'Vous valorisez tous deux le dialogue et la considération.',
  List<String> sharedPoints = const <String>[
    'Dialogue sincère',
    'Respect mutuel',
  ],
  List<String> topicsToExplore = const <String>[
    'Famille',
    'Finances',
    'Vision à 5 ans',
  ],
  List<String> suggestedIcebreakers = const <String>[
    'Comment aimez-vous aborder une décision importante ?',
  ],
  int? convergencePercentage = 75,
}) {
  return TierSummary(
    journeyId: journeyId,
    tierNumber: tierNumber,
    status: status,
    source: source,
    headline: status == RevelationSummaryStatus.ready ? headline : null,
    summaryText: status == RevelationSummaryStatus.ready ? summaryText : null,
    sharedPoints: status == RevelationSummaryStatus.ready
        ? sharedPoints
        : const <String>[],
    topicsToExplore: status == RevelationSummaryStatus.ready
        ? topicsToExplore
        : const <String>[],
    suggestedIcebreakers: status == RevelationSummaryStatus.ready
        ? suggestedIcebreakers
        : const <String>[],
    convergencePercentage:
        status == RevelationSummaryStatus.ready ? convergencePercentage : null,
    generatedAt: status == RevelationSummaryStatus.ready
        ? DateTime.utc(2026, 11, 28, 10, 33, 14)
        : null,
  );
}

void main() {
  group('RevelationNotifier', () {
    late FakeRevelationRepository fakeRepo;
    late ProviderContainer container;
    late ProviderSubscription<RevelationState> subscription;

    setUp(() {
      fakeRepo = FakeRevelationRepository();
      container = ProviderContainer(
        overrides: <Override>[
          revelationRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      subscription = container.listen(revelationNotifierProvider, (_, _) {});
    });

    tearDown(() async {
      subscription.close();
      container.dispose();
      await fakeRepo.dispose();
    });

    test('loads revealed pairs, READY summary with convergencePercentage, and unlocked next tier', () async {
      final notifier = container.read(revelationNotifierProvider.notifier);
      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 3,
        enableSummaryPolling: false,
      );

      final state = container.read(revelationNotifierProvider);
      expect(state.status, RevelationLoadStatus.ready);
      expect(state.revelation?.items.length, 1);
      expect(state.summary?.status, RevelationSummaryStatus.ready);
      expect(state.summary?.convergencePercentage, 75);
      expect(state.participants?.myDisplayName, 'Sarah');
      expect(state.participants?.partnerDisplayName, 'David');
      expect(state.canAdvanceToNextTier, isTrue);
      expect(state.nextTierNumber, 4);
      expect(fakeRepo.subscribedJourneys, <String>['journey-1']);
    });

    test('handles 403 TIER_NOT_REVEALED on revelation and on summary cleanly (R1)', () async {
      fakeRepo.nextRevelationError = const AppFailure.api(
        code: ApiErrorCode.tierNotRevealed,
        rawCode: 'TIER_NOT_REVEALED',
        statusCode: 403,
      );

      final notifier = container.read(revelationNotifierProvider.notifier);
      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 3,
        enableSummaryPolling: false,
      );

      var state = container.read(revelationNotifierProvider);
      expect(state.status, RevelationLoadStatus.notRevealed);
      expect(state.revelation, isNull);
      expect(state.summary, isNull);
      expect(state.canAdvanceToNextTier, isFalse);

      // Even if revelation succeeds, 403 TIER_NOT_REVEALED on summary must clear revelation (R1)
      fakeRepo
        ..nextRevelationError = null
        ..nextSummaryError = const AppFailure.api(
          code: ApiErrorCode.tierNotRevealed,
          rawCode: 'TIER_NOT_REVEALED',
          statusCode: 403,
        );

      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 3,
        enableSummaryPolling: false,
      );
      state = container.read(revelationNotifierProvider);
      expect(state.status, RevelationLoadStatus.notRevealed);
      expect(state.revelation, isNull);
      expect(state.summary, isNull);
    });

    test('handles non-403 revelation error and recoverable summary error', () async {
      fakeRepo.nextRevelationError = const AppFailure.network();
      final notifier = container.read(revelationNotifierProvider.notifier);

      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 2,
        enableSummaryPolling: false,
      );
      var state = container.read(revelationNotifierProvider);
      expect(state.status, RevelationLoadStatus.error);
      expect(state.failure, isA<NetworkFailure>());

      // Revelation succeeds while summary fails -> still shows cards + summaryFailure
      fakeRepo
        ..nextRevelationError = null
        ..nextSummaryError = const AppFailure.timeout();

      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 2,
        enableSummaryPolling: false,
      );
      state = container.read(revelationNotifierProvider);
      expect(state.status, RevelationLoadStatus.ready);
      expect(state.revelation, isNotNull);
      expect(state.summary, isNull);
      expect(state.summaryFailure, isA<TimeoutFailure>());

      // Manual refreshSummary recovers
      fakeRepo.nextSummaryError = null;
      await notifier.refreshSummary();
      state = container.read(revelationNotifierProvider);
      expect(state.summary?.status, RevelationSummaryStatus.ready);
      expect(state.summaryFailure, isNull);
    });

    test('transitions PENDING -> READY automatically on WS journey.summary_ready with convergencePercentage', () async {
      fakeRepo.summaryResult = makeTierSummary(
        journeyId: 'journey-1',
        tierNumber: 3,
        status: RevelationSummaryStatus.pending,
      );

      final notifier = container.read(revelationNotifierProvider.notifier);
      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 3,
        enableSummaryPolling: false,
      );

      var state = container.read(revelationNotifierProvider);
      expect(state.status, RevelationLoadStatus.ready);
      expect(state.summary?.status, RevelationSummaryStatus.pending);
      expect(state.summary?.convergencePercentage, isNull);

      // Prepare READY summary and emit WS event for another tier first (ignored)
      fakeRepo.summaryResult = makeTierSummary(
        journeyId: 'journey-1',
        tierNumber: 3,
        status: RevelationSummaryStatus.ready,
        convergencePercentage: 82,
      );
      final callsBefore = fakeRepo.getSummaryCalls;

      fakeRepo.realtimeController.add(
        SummaryReadyRealtimeEvent(
          journeyId: 'journey-1',
          tierNumber: 2,
          summaryStatus: RevelationSummaryStatus.ready,
          readyAt: DateTime.utc(2026, 11, 28, 10, 34),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(fakeRepo.getSummaryCalls, callsBefore);

      // Emit matching journey.summary_ready for tier 3
      fakeRepo.realtimeController.add(
        SummaryReadyRealtimeEvent(
          journeyId: 'journey-1',
          tierNumber: 3,
          summaryStatus: RevelationSummaryStatus.ready,
          readyAt: DateTime.utc(2026, 11, 28, 10, 34, 5),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      state = container.read(revelationNotifierProvider);
      expect(fakeRepo.getSummaryCalls, callsBefore + 1);
      expect(state.summary?.status, RevelationSummaryStatus.ready);
      expect(state.summary?.convergencePercentage, 82);
    });

    test('handles FAILED summary and journey.status_changed blocking next tier', () async {
      fakeRepo.summaryResult = makeTierSummary(
        status: RevelationSummaryStatus.failed,
      );
      final notifier = container.read(revelationNotifierProvider.notifier);

      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 3,
        enableSummaryPolling: false,
      );
      var state = container.read(revelationNotifierProvider);
      expect(state.summary?.status, RevelationSummaryStatus.failed);
      expect(state.canAdvanceToNextTier, isTrue);

      fakeRepo.realtimeController.add(
        RevelationStatusChangedRealtimeEvent(
          journeyId: 'journey-1',
          status: RevelationJourneyStatus.blocked,
          changedAt: DateTime.utc(2026, 11, 28, 11),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      state = container.read(revelationNotifierProvider);
      expect(state.isJourneyClosed, isTrue);
      expect(state.canAdvanceToNextTier, isFalse);
    });

    test('isolates state across journeyId / tierNumber switches and drops stale async responses', () async {
      final firstCompleter = Completer<TierRevelation>();
      fakeRepo.customGetTierRevelation = (String journeyId, int tierNumber) {
        if (journeyId == 'j-slow') {
          return firstCompleter.future;
        }
        return Future<TierRevelation>.value(
          makeTierRevelation(
            journeyId: journeyId,
            tierNumber: tierNumber,
            nextTierUnlocked: false,
          ),
        );
      };

      final notifier = container.read(revelationNotifierProvider.notifier);
      final slowFuture = notifier.loadRevelation(
        journeyId: 'j-slow',
        tierNumber: 1,
        enableSummaryPolling: false,
      );

      // Immediately switch to j-fast tier 5
      await notifier.loadRevelation(
        journeyId: 'j-fast',
        tierNumber: 5,
        enableSummaryPolling: false,
      );

      // Now complete stale j-slow load
      firstCompleter.complete(
        makeTierRevelation(journeyId: 'j-slow', tierNumber: 1),
      );
      await slowFuture;

      final state = container.read(revelationNotifierProvider);
      expect(state.journeyId, 'j-fast');
      expect(state.tierNumber, 5);
      expect(state.isFinalTierCompleted, isTrue);
      expect(state.canAdvanceToNextTier, isFalse);

      // Switching journey unsubscribes previous journey
      await notifier.loadRevelation(
        journeyId: 'j-third',
        tierNumber: 2,
        enableSummaryPolling: false,
      );
      expect(fakeRepo.unsubscribedJourneys, contains('j-fast'));
      expect(container.read(revelationNotifierProvider).journeyId, 'j-third');
    });

    test('refreshSummary propagates 403 TIER_NOT_REVEALED as notRevealed (R1)', () async {
      final notifier = container.read(revelationNotifierProvider.notifier);
      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 3,
        enableSummaryPolling: false,
      );

      fakeRepo.nextSummaryError = const AppFailure.api(
        code: ApiErrorCode.tierNotRevealed,
        rawCode: 'TIER_NOT_REVEALED',
        statusCode: 403,
      );
      await notifier.refreshSummary();

      final state = container.read(revelationNotifierProvider);
      expect(state.status, RevelationLoadStatus.notRevealed);
      expect(state.revelation, isNull);
    });

    test('queues refreshSummary when WS journey.summary_ready arrives during an in-flight refresh', () async {
      fakeRepo.summaryResult = makeTierSummary(
        journeyId: 'journey-1',
        tierNumber: 3,
        status: RevelationSummaryStatus.pending,
      );

      final notifier = container.read(revelationNotifierProvider.notifier);
      await notifier.loadRevelation(
        journeyId: 'journey-1',
        tierNumber: 3,
        enableSummaryPolling: false,
      );
      expect(
        container.read(revelationNotifierProvider).summary?.status,
        RevelationSummaryStatus.pending,
      );

      // First in-flight refresh returns PENDING; while it is awaiting, WS arrives
      // and READY becomes available for the queued follow-up refresh.
      final inFlightCompleter = Completer<TierSummary>();
      var summaryCallIndex = 0;
      fakeRepo.customGetTierSummary = (String journeyId, int tierNumber) {
        summaryCallIndex++;
        if (summaryCallIndex == 1) {
          return inFlightCompleter.future;
        }
        return Future<TierSummary>.value(
          makeTierSummary(
            journeyId: journeyId,
            tierNumber: tierNumber,
            status: RevelationSummaryStatus.ready,
            convergencePercentage: 91,
          ),
        );
      };

      final firstRefresh = notifier.refreshSummary();
      expect(
        container.read(revelationNotifierProvider).isRefreshingSummary,
        isTrue,
      );

      // WS journey.summary_ready arrives while first refresh is in-flight
      fakeRepo.realtimeController.add(
        SummaryReadyRealtimeEvent(
          journeyId: 'journey-1',
          tierNumber: 3,
          summaryStatus: RevelationSummaryStatus.ready,
          readyAt: DateTime.utc(2026, 11, 28, 10, 35),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      // Complete first in-flight refresh with stale PENDING
      inFlightCompleter.complete(
        makeTierSummary(
          journeyId: 'journey-1',
          tierNumber: 3,
          status: RevelationSummaryStatus.pending,
        ),
      );
      await firstRefresh;
      await Future<void>.delayed(Duration.zero);

      final state = container.read(revelationNotifierProvider);
      expect(summaryCallIndex, 2);
      expect(state.isRefreshingSummary, isFalse);
      expect(state.summary?.status, RevelationSummaryStatus.ready);
      expect(state.summary?.convergencePercentage, 91);
    });

    test('autoDispose tears down WS subscription when listener closes', () async {
      final notifier = container.read(revelationNotifierProvider.notifier);
      await notifier.loadRevelation(
        journeyId: 'journey-auto',
        tierNumber: 1,
        enableSummaryPolling: false,
      );
      expect(fakeRepo.subscribedJourneys, contains('journey-auto'));

      subscription.close();
      await Future<void>.delayed(Duration.zero);
      expect(fakeRepo.unsubscribedJourneys, contains('journey-auto'));
    });
  });
}
