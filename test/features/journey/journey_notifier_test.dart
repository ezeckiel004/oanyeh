import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/journey/data/journey_data_providers.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_entities.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_enums.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_realtime_event.dart';
import 'package:oanyeh/features/journey/domain/repositories/journey_repository.dart';
import 'package:oanyeh/features/journey/presentation/providers/journey_notifier.dart';

class FakeJourneyRepository implements JourneyRepository {
  JourneyDetail? journeyDetailResult;
  final Map<int, TierDetail> tierDetails = <int, TierDetail>{};
  final Map<int, AppFailure> tierErrors = <int, AppFailure>{};
  SubmitAnswerOutcome? submitAnswerOutcome;
  JourneyMyIdentity? myIdentityResult = const JourneyMyIdentity(
    displayName: 'Sarah',
  );

  Future<JourneyDetail> Function(String journeyId)? customGetJourneyDetail;
  AppFailure? nextJourneyError;
  AppFailure? nextTierError;
  AppFailure? nextSubmitError;

  final StreamController<JourneyRealtimeEvent> realtimeController =
      StreamController<JourneyRealtimeEvent>.broadcast();

  int getJourneyDetailCalls = 0;
  int getTierDetailCalls = 0;
  int submitAnswerCalls = 0;
  final List<String> subscribedJourneys = <String>[];
  final List<String> unsubscribedJourneys = <String>[];
  SubmitAnswerInput? lastSubmitInput;

  @override
  Future<JourneyListPage> listJourneys({int page = 1, int limit = 20}) async {
    return const JourneyListPage(
      items: <JourneyListItem>[],
      pagination: JourneyPagination(page: 1, limit: 20, total: 0, totalPages: 1),
    );
  }

  @override
  Future<JourneyDetail> getJourneyByMatch(String matchId) async {
    return journeyDetailResult ?? makeJourneyDetail();
  }

  @override
  Future<JourneyDetail> getJourneyDetail(String journeyId) async {
    getJourneyDetailCalls++;
    if (customGetJourneyDetail != null) {
      return customGetJourneyDetail!(journeyId);
    }
    if (nextJourneyError != null) {
      throw nextJourneyError!;
    }
    return journeyDetailResult ?? makeJourneyDetail(journeyId: journeyId);
  }

  @override
  Future<TierDetail> getTierDetail({
    required String journeyId,
    required int tierNumber,
  }) async {
    getTierDetailCalls++;
    if (nextTierError != null) {
      throw nextTierError!;
    }
    if (tierErrors.containsKey(tierNumber)) {
      throw tierErrors[tierNumber]!;
    }
    return tierDetails[tierNumber] ??
        makeTierDetail(journeyId: journeyId, tierNumber: tierNumber);
  }

  @override
  Future<SubmitAnswerOutcome> submitAnswer(SubmitAnswerInput input) async {
    submitAnswerCalls++;
    lastSubmitInput = input;
    if (nextSubmitError != null) {
      throw nextSubmitError!;
    }
    return submitAnswerOutcome ??
        SubmitAnswerOutcome(
          myAnswer: MyQuestionAnswer(
            answerId: 'ans-submitted',
            selectedOptionKey: input.selectedOptionKey,
            selectedOptionLabel: input.selectedOptionKey,
            textResponse: input.textResponse,
            submittedAt: DateTime.utc(2026, 11, 28, 12),
          ),
          tierNumber: input.tierNumber,
          tierStatus: TierStatus.inProgress,
          myAnsweredCount: 1,
          totalQuestions: 5,
          justRevealed: false,
          nextTierUnlocked: false,
        );
  }

  @override
  Future<JourneyMyIdentity?> getMyIdentity() async {
    return myIdentityResult;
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
  Stream<JourneyRealtimeEvent> watchJourneyEvents(String journeyId) {
    return realtimeController.stream.where(
      (JourneyRealtimeEvent event) => event.journeyId == journeyId,
    );
  }

  Future<void> dispose() async {
    await realtimeController.close();
  }
}

JourneyDetail makeJourneyDetail({
  String journeyId = 'journey-1',
  int currentTierNumber = 3,
  JourneyStatus status = JourneyStatus.active,
  JourneyMode mode = JourneyMode.dating,
  JourneyFaithMode faithMode = JourneyFaithMode.withFaith,
}) {
  return JourneyDetail(
    journeyId: journeyId,
    matchId: 'match-1',
    mode: mode,
    faithMode: faithMode,
    status: status,
    currentTierNumber: currentTierNumber,
    totalTiers: 5,
    partner: const JourneyPartnerSummary(
      userId: 'partner-1',
      displayName: 'David',
      age: 31,
      city: 'Lyon',
      countryCode: 'FR',
      faithPreference: JourneyFaithMode.withFaith,
    ),
    tiers: List<JourneyTierBadge>.generate(5, (int index) {
      final number = index + 1;
      final tierStatus = number < currentTierNumber
          ? TierStatus.completed
          : (number == currentTierNumber
              ? TierStatus.inProgress
              : TierStatus.locked);
      return JourneyTierBadge(
        tierNumber: number,
        status: tierStatus,
        questionsCount: 5,
        myAnsweredCount: tierStatus == TierStatus.completed ? 5 : 0,
        partnerAnsweredCount: tierStatus == TierStatus.completed ? 5 : 1,
        isRevealed: tierStatus == TierStatus.completed,
      );
    }),
    startedAt: DateTime.utc(2026, 11, 26),
  );
}

TierDetail makeTierDetail({
  String journeyId = 'journey-1',
  int tierNumber = 3,
  TierStatus status = TierStatus.inProgress,
  bool isRevealed = false,
  int myAnsweredCount = 0,
  int partnerAnsweredCount = 1,
  List<TierQuestion>? questions,
}) {
  final defaultQuestions = questions ??
      <TierQuestion>[
        const TierQuestion(
          journeyQuestionId: 'jq-1',
          orderIndex: 1,
          category: QuestionCategory.coreValues,
          questionType: JourneyQuestionType.choiceWithNote,
          promptText:
              'Qu\'est-ce qui compte le plus pour toi dans un engagement durable ?',
          helperText: 'Choisis l\'essentiel et précise si tu le souhaites.',
          options: <QuestionOption>[
            QuestionOption(
              optionKey: 'communication',
              label: 'Communication',
              orderIndex: 1,
            ),
            QuestionOption(
              optionKey: 'respect',
              label: 'Respect',
              orderIndex: 2,
            ),
            QuestionOption(
              optionKey: 'faith',
              label: 'Foi & convictions',
              orderIndex: 3,
            ),
            QuestionOption(
              optionKey: 'life_project',
              label: 'Projet de vie',
              orderIndex: 4,
            ),
          ],
          partnerHasAnswered: true,
        ),
        const TierQuestion(
          journeyQuestionId: 'jq-2',
          orderIndex: 2,
          category: QuestionCategory.communication,
          questionType: JourneyQuestionType.singleChoice,
          promptText: 'Comment préfères-tu aborder un sujet sensible ?',
          options: <QuestionOption>[
            QuestionOption(
              optionKey: 'calm_talk',
              label: 'En parler calmement le jour même',
              orderIndex: 1,
            ),
            QuestionOption(
              optionKey: 'step_back',
              label: 'Prendre un temps de recul puis échanger',
              orderIndex: 2,
            ),
          ],
          partnerHasAnswered: false,
        ),
        const TierQuestion(
          journeyQuestionId: 'jq-3',
          orderIndex: 3,
          category: QuestionCategory.futurePlans,
          questionType: JourneyQuestionType.openText,
          promptText: 'Quel rêve aimerais-tu construire à deux ?',
          options: <QuestionOption>[],
          partnerHasAnswered: false,
        ),
      ];

  return TierDetail(
    journeyId: journeyId,
    tierNumber: tierNumber,
    totalTiers: 5,
    status: status,
    isRevealed: isRevealed,
    myAnsweredCount: myAnsweredCount,
    partnerAnsweredCount: partnerAnsweredCount,
    totalQuestions: 5,
    summaryAvailable: isRevealed,
    questions: defaultQuestions,
  );
}

void main() {
  group('JourneyNotifier', () {
    late FakeJourneyRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeJourneyRepository();
      container = ProviderContainer(
        overrides: <Override>[
          journeyRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() async {
      container.dispose();
      await fakeRepo.dispose();
    });

    test('loadJourney populates journey, active tier, identity, and subscribes to WS', () async {
      fakeRepo.journeyDetailResult = makeJourneyDetail(currentTierNumber: 3);
      fakeRepo.tierDetails[3] = makeTierDetail(
        tierNumber: 3,
        questions: <TierQuestion>[
          TierQuestion(
            journeyQuestionId: 'jq-1',
            orderIndex: 1,
            category: QuestionCategory.coreValues,
            questionType: JourneyQuestionType.singleChoice,
            promptText: 'Question déjà répondue',
            options: const <QuestionOption>[
              QuestionOption(optionKey: 'a', label: 'A', orderIndex: 1),
            ],
            myAnswer: MyQuestionAnswer(
              answerId: 'ans-1',
              selectedOptionKey: 'a',
              submittedAt: DateTime.utc(2026, 11, 28),
            ),
            partnerHasAnswered: true,
          ),
          const TierQuestion(
            journeyQuestionId: 'jq-2',
            orderIndex: 2,
            category: QuestionCategory.communication,
            questionType: JourneyQuestionType.choiceWithNote,
            promptText: 'Question suivante',
            options: <QuestionOption>[
              QuestionOption(optionKey: 'b', label: 'B', orderIndex: 1),
            ],
            partnerHasAnswered: false,
          ),
        ],
      );

      final notifier = container.read(journeyNotifierProvider.notifier);
      await notifier.loadJourney('journey-1');

      final state = container.read(journeyNotifierProvider);
      expect(state.status, JourneyLoadStatus.ready);
      expect(state.journey?.partner.displayName, 'David');
      expect(state.myIdentity?.displayName, 'Sarah');
      expect(state.selectedTierNumber, 3);
      expect(state.currentQuestionIndex, 1);
      expect(fakeRepo.subscribedJourneys, <String>['journey-1']);
    });

    test('loadJourney handles 403 TIER_LOCKED deep link fallback and fatal network errors', () async {
      fakeRepo.journeyDetailResult = makeJourneyDetail(currentTierNumber: 2);
      fakeRepo.tierErrors[4] = const AppFailure.api(
        code: ApiErrorCode.tierLocked,
        rawCode: 'TIER_LOCKED',
        statusCode: 403,
      );
      fakeRepo.tierDetails[2] = makeTierDetail(tierNumber: 2);

      final notifier = container.read(journeyNotifierProvider.notifier);
      await notifier.loadJourney('journey-1', initialTierNumber: 4);

      var state = container.read(journeyNotifierProvider);
      expect(state.status, JourneyLoadStatus.ready);
      expect(state.activeTier?.tierNumber, 2);
      expect(state.lockedTierAttempt, 4);
      expect(
        state.actionFailure,
        isA<ApiFailure>().having(
          (ApiFailure f) => f.code,
          'code',
          ApiErrorCode.tierLocked,
        ),
      );

      notifier.clearFeedback();
      expect(container.read(journeyNotifierProvider).actionFailure, isNull);
      expect(container.read(journeyNotifierProvider).lockedTierAttempt, isNull);

      fakeRepo.nextJourneyError = const AppFailure.network();
      await notifier.loadJourney('journey-2');
      state = container.read(journeyNotifierProvider);
      expect(state.status, JourneyLoadStatus.error);
      expect(state.failure, isA<NetworkFailure>());
      expect(state.journey, isNull);
      expect(state.activeTier, isNull);
      expect(fakeRepo.unsubscribedJourneys, <String>['journey-1']);
    });

    test('selectTier switches unlocked tiers and handles 403 TIER_LOCKED cleanly (R2)', () async {
      fakeRepo.journeyDetailResult = makeJourneyDetail(currentTierNumber: 3);
      fakeRepo.tierDetails[3] = makeTierDetail(tierNumber: 3);
      fakeRepo.tierDetails[1] = makeTierDetail(
        tierNumber: 1,
        status: TierStatus.completed,
        isRevealed: true,
      );
      fakeRepo.tierErrors[4] = const AppFailure.api(
        code: ApiErrorCode.tierLocked,
        rawCode: 'TIER_LOCKED',
        statusCode: 403,
      );

      final notifier = container.read(journeyNotifierProvider.notifier);
      await notifier.loadJourney('journey-1');

      // Tap locked tier 4 -> keeps tier 3 visible and reports lockedTierAttempt = 4
      await notifier.selectTier(4);
      var state = container.read(journeyNotifierProvider);
      expect(state.activeTier?.tierNumber, 3);
      expect(state.lockedTierAttempt, 4);
      expect(
        state.actionFailure,
        isA<ApiFailure>().having(
          (ApiFailure f) => f.code,
          'code',
          ApiErrorCode.tierLocked,
        ),
      );

      // Tap completed tier 1 -> switches cleanly
      await notifier.selectTier(1);
      state = container.read(journeyNotifierProvider);
      expect(state.activeTier?.tierNumber, 1);
      expect(state.actionFailure, isNull);
    });

    test('submitCurrentAnswer saves answer, advances question, and triggers revelation redirect on justRevealed == true', () async {
      fakeRepo.journeyDetailResult = makeJourneyDetail(currentTierNumber: 3);
      fakeRepo.tierDetails[3] = makeTierDetail(tierNumber: 3);

      final notifier = container.read(journeyNotifierProvider.notifier);
      await notifier.loadJourney('journey-1');

      // Select option & optional note on Q1
      notifier.selectOption('respect');
      notifier.updateNoteDraft('C\'est le socle.');
      expect(container.read(journeyNotifierProvider).canSubmitCurrentAnswer, isTrue);

      fakeRepo.submitAnswerOutcome = SubmitAnswerOutcome(
        myAnswer: MyQuestionAnswer(
          answerId: 'ans-1',
          selectedOptionKey: 'respect',
          selectedOptionLabel: 'Respect',
          textResponse: 'C\'est le socle.',
          submittedAt: DateTime.utc(2026, 11, 28, 12),
        ),
        tierNumber: 3,
        tierStatus: TierStatus.inProgress,
        myAnsweredCount: 1,
        totalQuestions: 5,
        justRevealed: false,
        nextTierUnlocked: false,
      );

      await notifier.submitCurrentAnswer();
      var state = container.read(journeyNotifierProvider);
      expect(state.answerSubmittedBanner, isTrue);
      expect(state.pendingRevelationTier, isNull);
      // Auto-advanced to Q2 (index 1)
      expect(state.currentQuestionIndex, 1);
      expect(state.activeTier?.questions.first.isAnsweredByMe, isTrue);
      expect(state.activeTier?.myAnsweredCount, 1);

      // Navigate manually between questions
      notifier.previousQuestion();
      expect(container.read(journeyNotifierProvider).currentQuestionIndex, 0);
      notifier.nextQuestion();
      expect(container.read(journeyNotifierProvider).currentQuestionIndex, 1);

      // Submit Q2 with justRevealed == true and nextTierUnlocked == true
      notifier.selectOption('calm_talk');
      fakeRepo.submitAnswerOutcome = SubmitAnswerOutcome(
        myAnswer: MyQuestionAnswer(
          answerId: 'ans-2',
          selectedOptionKey: 'calm_talk',
          selectedOptionLabel: 'En parler calmement le jour même',
          submittedAt: DateTime.utc(2026, 11, 28, 12, 5),
        ),
        tierNumber: 3,
        tierStatus: TierStatus.completed,
        myAnsweredCount: 5,
        totalQuestions: 5,
        justRevealed: true,
        nextTierUnlocked: true,
        unlockedTierNumber: 4,
      );

      await notifier.submitCurrentAnswer();
      state = container.read(journeyNotifierProvider);
      expect(state.pendingRevelationTier, 3);
      expect(state.activeTier?.isRevealed, isTrue);
      expect(state.activeTier?.status, TierStatus.completed);
      expect(state.journey?.currentTierNumber, 4);
      expect(state.journey?.tiers[3].status, TierStatus.inProgress);

      notifier.consumePendingRevelationNavigation();
      expect(container.read(journeyNotifierProvider).pendingRevelationTier, isNull);
    });

    test('submitCurrentAnswer handles API errors cleanly', () async {
      fakeRepo.journeyDetailResult = makeJourneyDetail(currentTierNumber: 3);
      fakeRepo.tierDetails[3] = makeTierDetail(tierNumber: 3);

      final notifier = container.read(journeyNotifierProvider.notifier);
      await notifier.loadJourney('journey-1');
      notifier.selectOption('respect');

      fakeRepo.nextSubmitError = const AppFailure.api(
        code: ApiErrorCode.tierLocked,
        rawCode: 'TIER_LOCKED',
        statusCode: 403,
      );
      final outcome = await notifier.submitCurrentAnswer();
      expect(outcome, isNull);
      var state = container.read(journeyNotifierProvider);
      expect(state.lockedTierAttempt, 3);
      expect(state.isSubmittingAnswer, isFalse);

      fakeRepo.nextSubmitError = const AppFailure.network();
      await notifier.submitCurrentAnswer();
      state = container.read(journeyNotifierProvider);
      expect(state.actionFailure, isA<NetworkFailure>());
    });

    test('WebSocket events update partner progress (R1), trigger revelation redirect, and handle status changes', () async {
      fakeRepo.journeyDetailResult = makeJourneyDetail(currentTierNumber: 3);
      fakeRepo.tierDetails[3] = makeTierDetail(
        tierNumber: 3,
        partnerAnsweredCount: 1,
      );

      final notifier = container.read(journeyNotifierProvider.notifier);
      await notifier.loadJourney('journey-1');

      // 1. journey.partner_answered updates count without exposing any answer
      fakeRepo.realtimeController.add(
        PartnerAnsweredRealtimeEvent(
          journeyId: 'journey-1',
          tierNumber: 3,
          actorAnsweredCount: 4,
          totalQuestions: 5,
          actorCompletedTier: false,
          occurredAt: DateTime.utc(2026, 11, 28, 12, 10),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      var state = container.read(journeyNotifierProvider);
      expect(state.activeTier?.partnerAnsweredCount, 4);
      expect(state.journey?.tiers[2].partnerAnsweredCount, 4);
      expect(state.pendingRevelationTier, isNull);

      // 2. journey.tier_revealed unlocks tier 4 and sets pendingRevelationTier = 3
      fakeRepo.realtimeController.add(
        TierRevealedRealtimeEvent(
          journeyId: 'journey-1',
          tierNumber: 3,
          unlockedTierNumber: 4,
          journeyCompleted: false,
          summaryStatus: JourneySummaryStatus.ready,
          revealedAt: DateTime.utc(2026, 11, 28, 12, 11),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      state = container.read(journeyNotifierProvider);
      expect(state.pendingRevelationTier, 3);
      expect(state.activeTier?.isRevealed, isTrue);
      expect(state.activeTier?.summaryAvailable, isTrue);
      expect(state.journey?.tiers[3].status, TierStatus.inProgress);

      notifier.consumePendingRevelationNavigation();
      // Duplicate WS reveal for same tier does not re-trigger
      fakeRepo.realtimeController.add(
        TierRevealedRealtimeEvent(
          journeyId: 'journey-1',
          tierNumber: 3,
          unlockedTierNumber: 4,
          journeyCompleted: false,
          summaryStatus: JourneySummaryStatus.ready,
          revealedAt: DateTime.utc(2026, 11, 28, 12, 11),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      expect(container.read(journeyNotifierProvider).pendingRevelationTier, isNull);

      // 3. journey.status_changed closes journey cleanly
      fakeRepo.realtimeController.add(
        JourneyStatusChangedRealtimeEvent(
          journeyId: 'journey-1',
          status: JourneyStatus.unmatched,
          changedAt: DateTime.utc(2026, 11, 28, 12, 15),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      state = container.read(journeyNotifierProvider);
      expect(state.isJourneyClosed, isTrue);
      expect(state.canSubmitCurrentAnswer, isFalse);
    });

    test('generation guard ignores stale loadJourney results', () async {
      final staleCompleter = Completer<JourneyDetail>();
      final freshCompleter = Completer<JourneyDetail>();
      var calls = 0;

      fakeRepo.customGetJourneyDetail = (String id) {
        calls++;
        return calls == 1 ? staleCompleter.future : freshCompleter.future;
      };
      fakeRepo.tierDetails[1] = makeTierDetail(tierNumber: 1);
      fakeRepo.tierDetails[2] = makeTierDetail(tierNumber: 2);

      final notifier = container.read(journeyNotifierProvider.notifier);
      final first = notifier.loadJourney('journey-old');
      final second = notifier.loadJourney('journey-new');

      freshCompleter.complete(
        makeJourneyDetail(journeyId: 'journey-new', currentTierNumber: 2),
      );
      await second;

      staleCompleter.complete(
        makeJourneyDetail(journeyId: 'journey-old', currentTierNumber: 1),
      );
      await first;

      final state = container.read(journeyNotifierProvider);
      expect(state.journey?.journeyId, 'journey-new');
      expect(state.selectedTierNumber, 2);
    });

    test('switching journeyId clears old state/WS on error, while same-journey refresh error preserves journey and exposes failure', () async {
      fakeRepo.journeyDetailResult = makeJourneyDetail(currentTierNumber: 3);
      fakeRepo.tierDetails[3] = makeTierDetail(tierNumber: 3);

      final notifier = container.read(journeyNotifierProvider.notifier);
      await notifier.loadJourney('journey-1');
      notifier.selectOption('respect');
      notifier.updateNoteDraft('Ma note');

      // Pull-to-refresh error on same journeyId preserves journey and sets failure
      fakeRepo.nextJourneyError = const AppFailure.network();
      await notifier.loadJourney('journey-1');
      var state = container.read(journeyNotifierProvider);
      expect(state.status, JourneyLoadStatus.error);
      expect(state.journey?.journeyId, 'journey-1');
      expect(state.activeTier?.tierNumber, 3);
      expect(state.failure, isA<NetworkFailure>());
      expect(fakeRepo.unsubscribedJourneys, isEmpty);

      // Switching to journey-2 on error clears old journey, draft, and tears down WS
      await notifier.loadJourney('journey-2');
      state = container.read(journeyNotifierProvider);
      expect(state.status, JourneyLoadStatus.error);
      expect(state.journey, isNull);
      expect(state.activeTier, isNull);
      expect(state.selectedOptionKey, isNull);
      expect(state.noteDraft, isEmpty);
      expect(state.failure, isA<NetworkFailure>());
      expect(fakeRepo.unsubscribedJourneys, <String>['journey-1']);
    });
  });
}
