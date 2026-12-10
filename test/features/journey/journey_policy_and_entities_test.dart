import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_entities.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_enums.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_policy.dart';
import 'package:oanyeh/features/journey/domain/entities/journey_realtime_event.dart';

void main() {
  group('JourneyPolicy & domain entities', () {
    const partner = JourneyPartnerSummary(
      userId: 'partner-1',
      displayName: 'David',
      age: 31,
      city: 'Lyon',
      countryCode: 'FR',
      faithPreference: JourneyFaithMode.withFaith,
    );

    const opt1 = QuestionOption(
      optionKey: 'communication',
      label: 'Communication',
      orderIndex: 1,
    );
    const opt2 = QuestionOption(
      optionKey: 'respect',
      label: 'Respect',
      orderIndex: 2,
    );

    final answered = MyQuestionAnswer(
      answerId: 'ans-1',
      selectedOptionKey: 'respect',
      selectedOptionLabel: 'Respect',
      textResponse: 'Toujours se parler vrai.',
      submittedAt: DateTime.utc(2026, 11, 28, 10, 30),
    );

    const singleChoiceQ = TierQuestion(
      journeyQuestionId: 'q-1',
      orderIndex: 1,
      category: QuestionCategory.coreValues,
      questionType: JourneyQuestionType.singleChoice,
      promptText: 'Qu\'est-ce qui compte le plus ?',
      options: <QuestionOption>[opt1, opt2],
      partnerHasAnswered: false,
    );

    const choiceWithNoteQ = TierQuestion(
      journeyQuestionId: 'q-2',
      orderIndex: 2,
      category: QuestionCategory.communication,
      questionType: JourneyQuestionType.choiceWithNote,
      promptText: 'Comment gères-tu les désaccords ?',
      helperText: 'Ajoute une nuance si tu le souhaites.',
      options: <QuestionOption>[opt1, opt2],
      partnerHasAnswered: true,
    );

    const openTextQ = TierQuestion(
      journeyQuestionId: 'q-3',
      orderIndex: 3,
      category: QuestionCategory.futurePlans,
      questionType: JourneyQuestionType.openText,
      promptText: 'Où te vois-tu dans 5 ans ?',
      options: <QuestionOption>[],
      partnerHasAnswered: false,
    );

    const unknownQ = TierQuestion(
      journeyQuestionId: 'q-4',
      orderIndex: 4,
      category: QuestionCategory.unknown,
      questionType: JourneyQuestionType.unknown,
      promptText: 'Question générique',
      options: <QuestionOption>[],
      partnerHasAnswered: false,
    );

    test('JourneyPolicy note visibility, requirements and validation', () {
      expect(
        JourneyPolicy.shouldShowNoteField(JourneyQuestionType.singleChoice),
        isFalse,
      );
      expect(
        JourneyPolicy.shouldShowNoteField(JourneyQuestionType.choiceWithNote),
        isTrue,
      );
      expect(
        JourneyPolicy.shouldShowNoteField(JourneyQuestionType.openText),
        isTrue,
      );

      expect(
        JourneyPolicy.requiresOptionSelection(JourneyQuestionType.singleChoice),
        isTrue,
      );
      expect(
        JourneyPolicy.requiresOptionSelection(
          JourneyQuestionType.choiceWithNote,
        ),
        isTrue,
      );
      expect(
        JourneyPolicy.requiresOptionSelection(JourneyQuestionType.openText),
        isFalse,
      );
      expect(
        JourneyPolicy.requiresTextResponse(JourneyQuestionType.openText),
        isTrue,
      );
      expect(
        JourneyPolicy.requiresTextResponse(JourneyQuestionType.choiceWithNote),
        isFalse,
      );

      expect(
        JourneyPolicy.canSubmitAnswer(
          question: singleChoiceQ,
          selectedOptionKey: null,
        ),
        isFalse,
      );
      expect(
        JourneyPolicy.canSubmitAnswer(
          question: singleChoiceQ,
          selectedOptionKey: 'respect',
        ),
        isTrue,
      );
      expect(
        JourneyPolicy.canSubmitAnswer(
          question: choiceWithNoteQ,
          selectedOptionKey: 'communication',
          textResponse: '   ',
        ),
        isTrue,
      );
      expect(
        JourneyPolicy.canSubmitAnswer(
          question: openTextQ,
          textResponse: '   ',
        ),
        isFalse,
      );
      expect(
        JourneyPolicy.canSubmitAnswer(
          question: openTextQ,
          textResponse: 'Construire un foyer apaisé.',
        ),
        isTrue,
      );
      expect(
        JourneyPolicy.canSubmitAnswer(
          question: openTextQ,
          textResponse: 'a' * (JourneyPolicy.maxTextResponseLength + 1),
        ),
        isFalse,
      );
      expect(
        JourneyPolicy.canSubmitAnswer(
          question: singleChoiceQ.copyWith(myAnswer: answered),
          selectedOptionKey: 'respect',
        ),
        isFalse,
      );
      expect(
        JourneyPolicy.canSubmitAnswer(
          question: unknownQ,
          selectedOptionKey: 'x',
          textResponse: 'y',
        ),
        isFalse,
      );
    });

    test('JourneyPolicy buildSubmitInput, firstUnansweredQuestionIndex, sortedTiers, clampTierNumber', () {
      final singleInput = JourneyPolicy.buildSubmitInput(
        journeyId: 'j-1',
        tierNumber: 1,
        question: singleChoiceQ,
        selectedOptionKey: ' respect ',
        textResponse: 'ignored note',
      );
      expect(singleInput.selectedOptionKey, 'respect');
      expect(singleInput.textResponse, isNull);

      final noteInput = JourneyPolicy.buildSubmitInput(
        journeyId: 'j-1',
        tierNumber: 2,
        question: choiceWithNoteQ,
        selectedOptionKey: 'communication',
        textResponse: '  Avec écoute  ',
      );
      expect(noteInput.selectedOptionKey, 'communication');
      expect(noteInput.textResponse, 'Avec écoute');

      final openInput = JourneyPolicy.buildSubmitInput(
        journeyId: 'j-1',
        tierNumber: 3,
        question: openTextQ,
        selectedOptionKey: 'ignored',
        textResponse: ' Ma vision ',
      );
      expect(openInput.selectedOptionKey, isNull);
      expect(openInput.textResponse, 'Ma vision');

      final answeredFirst = singleChoiceQ.copyWith(myAnswer: answered);
      expect(
        JourneyPolicy.firstUnansweredQuestionIndex(
          <TierQuestion>[answeredFirst, choiceWithNoteQ],
        ),
        1,
      );
      expect(
        JourneyPolicy.firstUnansweredQuestionIndex(
          <TierQuestion>[answeredFirst],
        ),
        0,
      );
      expect(
        JourneyPolicy.firstUnansweredQuestionIndex(const <TierQuestion>[]),
        0,
      );

      const t3 = JourneyTierBadge(
        tierNumber: 3,
        status: TierStatus.locked,
        questionsCount: 5,
        myAnsweredCount: 0,
        partnerAnsweredCount: 0,
        isRevealed: false,
      );
      const t1 = JourneyTierBadge(
        tierNumber: 1,
        status: TierStatus.completed,
        questionsCount: 5,
        myAnsweredCount: 5,
        partnerAnsweredCount: 5,
        isRevealed: true,
      );
      expect(
        JourneyPolicy.sortedTiers(<JourneyTierBadge>[t3, t1])
            .map((JourneyTierBadge b) => b.tierNumber),
        <int>[1, 3],
      );

      expect(JourneyPolicy.clampTierNumber(0), 1);
      expect(JourneyPolicy.clampTierNumber(9, totalTiers: 5), 5);
      expect(JourneyPolicy.clampTierNumber(35), 30);
      expect(JourneyPolicy.clampTierNumber(3), 3);
      expect(JourneyPolicy.clampTierNumber(3, totalTiers: 0), 1);
      expect(JourneyPolicy.chapterForTier(1), 1);
      expect(JourneyPolicy.chapterForTier(6), 2);
      expect(JourneyPolicy.chapterForTier(30), 6);
    });

    test('Domain entities support initials, copyWith, equality and hashCode', () {
      const me = JourneyMyIdentity(displayName: 'Sarah');
      expect(me.initials, 'S');
      expect(
        const JourneyMyIdentity(displayName: '  ').initials,
        '?',
      );
      expect(me, const JourneyMyIdentity(displayName: 'Sarah'));
      expect(me.hashCode, const JourneyMyIdentity(displayName: 'Sarah').hashCode);

      expect(partner.initials, 'D');
      expect(
        const JourneyPartnerSummary(
          userId: 'p',
          displayName: '',
          age: 25,
          countryCode: 'FR',
          faithPreference: JourneyFaithMode.withoutFaith,
        ).initials,
        '?',
      );
      expect(partner.hashCode, isNotNull);

      const pagination = JourneyPagination(
        page: 1,
        limit: 20,
        total: 30,
        totalPages: 2,
      );
      expect(pagination.hasNextPage, isTrue);
      expect(
        const JourneyPagination(page: 2, limit: 20, total: 30, totalPages: 2)
            .hasNextPage,
        isFalse,
      );
      expect(
        pagination,
        const JourneyPagination(page: 1, limit: 20, total: 30, totalPages: 2),
      );
      expect(pagination.hashCode, isNotNull);

      const badge = JourneyTierBadge(
        tierNumber: 1,
        status: TierStatus.inProgress,
        questionsCount: 5,
        myAnsweredCount: 2,
        partnerAnsweredCount: 1,
        isRevealed: false,
      );
      final updatedBadge = badge.copyWith(
        status: TierStatus.completed,
        myAnsweredCount: 5,
        partnerAnsweredCount: 5,
        isRevealed: true,
      );
      expect(updatedBadge.status, TierStatus.completed);
      expect(badge == updatedBadge, isFalse);
      expect(badge, badge.copyWith());
      expect(badge.hashCode, badge.copyWith().hashCode);

      final listItem = JourneyListItem(
        journeyId: 'j-1',
        matchId: 'm-1',
        mode: JourneyMode.dating,
        faithMode: JourneyFaithMode.withFaith,
        status: JourneyStatus.active,
        currentTierNumber: 1,
        totalTiers: 5,
        partner: partner,
        startedAt: DateTime.utc(2026, 11, 28),
      );
      final listPage = JourneyListPage(
        items: <JourneyListItem>[listItem],
        pagination: pagination,
      );
      expect(
        listPage,
        JourneyListPage(items: <JourneyListItem>[listItem], pagination: pagination),
      );
      expect(listPage.hashCode, isNotNull);
      expect(listItem.hashCode, isNotNull);

      final detail = JourneyDetail(
        journeyId: 'j-1',
        matchId: 'm-1',
        mode: JourneyMode.dating,
        faithMode: JourneyFaithMode.withFaith,
        status: JourneyStatus.active,
        currentTierNumber: 1,
        totalTiers: 5,
        partner: partner,
        tiers: <JourneyTierBadge>[badge],
        startedAt: DateTime.utc(2026, 11, 28),
      );
      final detail2 = detail.copyWith(currentTierNumber: 2);
      expect(detail2.currentTierNumber, 2);
      expect(detail == detail2, isFalse);
      expect(detail, detail.copyWith());
      expect(detail.hashCode, detail.copyWith().hashCode);

      expect(opt1, const QuestionOption(optionKey: 'communication', label: 'Communication', orderIndex: 1));
      expect(opt1.hashCode, isNotNull);
      expect(answered.hashCode, isNotNull);
      expect(singleChoiceQ, singleChoiceQ.copyWith());
      expect(singleChoiceQ.hashCode, isNotNull);

      final tierDetail = TierDetail(
        journeyId: 'j-1',
        tierNumber: 1,
        totalTiers: 5,
        status: TierStatus.inProgress,
        isRevealed: false,
        myAnsweredCount: 1,
        partnerAnsweredCount: 2,
        totalQuestions: 5,
        summaryAvailable: false,
        questions: <TierQuestion>[singleChoiceQ, choiceWithNoteQ],
      );
      final revealedTier = tierDetail.copyWith(
        status: TierStatus.completed,
        isRevealed: true,
        summaryAvailable: true,
      );
      expect(revealedTier.isRevealed, isTrue);
      expect(tierDetail, tierDetail.copyWith());
      expect(tierDetail.hashCode, isNotNull);

      const input = SubmitAnswerInput(
        journeyId: 'j-1',
        tierNumber: 1,
        journeyQuestionId: 'q-1',
        selectedOptionKey: 'respect',
      );
      expect(
        input,
        const SubmitAnswerInput(
          journeyId: 'j-1',
          tierNumber: 1,
          journeyQuestionId: 'q-1',
          selectedOptionKey: 'respect',
        ),
      );
      expect(input.hashCode, isNotNull);

      final outcome = SubmitAnswerOutcome(
        myAnswer: answered,
        tierNumber: 1,
        tierStatus: TierStatus.completed,
        myAnsweredCount: 5,
        totalQuestions: 5,
        justRevealed: true,
        nextTierUnlocked: true,
        unlockedTierNumber: 2,
      );
      expect(outcome.hashCode, isNotNull);
      expect(outcome, SubmitAnswerOutcome(
        myAnswer: answered,
        tierNumber: 1,
        tierStatus: TierStatus.completed,
        myAnsweredCount: 5,
        totalQuestions: 5,
        justRevealed: true,
        nextTierUnlocked: true,
        unlockedTierNumber: 2,
      ));

      final ev1 = PartnerAnsweredRealtimeEvent(
        journeyId: 'j-1',
        tierNumber: 1,
        actorAnsweredCount: 3,
        totalQuestions: 5,
        actorCompletedTier: false,
        occurredAt: DateTime.utc(2026, 11, 28, 10, 32),
      );
      expect(
        ev1,
        PartnerAnsweredRealtimeEvent(
          journeyId: 'j-1',
          tierNumber: 1,
          actorAnsweredCount: 3,
          totalQuestions: 5,
          actorCompletedTier: false,
          occurredAt: DateTime.utc(2026, 11, 28, 10, 32),
        ),
      );
      expect(ev1.hashCode, isNotNull);

      final ev2 = TierRevealedRealtimeEvent(
        journeyId: 'j-1',
        tierNumber: 1,
        unlockedTierNumber: 2,
        journeyCompleted: false,
        summaryStatus: JourneySummaryStatus.pending,
        revealedAt: DateTime.utc(2026, 11, 28, 10, 33),
      );
      expect(ev2.hashCode, isNotNull);
      expect(
        ev2,
        TierRevealedRealtimeEvent(
          journeyId: 'j-1',
          tierNumber: 1,
          unlockedTierNumber: 2,
          journeyCompleted: false,
          summaryStatus: JourneySummaryStatus.pending,
          revealedAt: DateTime.utc(2026, 11, 28, 10, 33),
        ),
      );

      final ev3 = JourneyStatusChangedRealtimeEvent(
        journeyId: 'j-1',
        status: JourneyStatus.unmatched,
        changedAt: DateTime.utc(2026, 11, 28, 10, 40),
      );
      expect(ev3.hashCode, isNotNull);
      expect(
        ev3,
        JourneyStatusChangedRealtimeEvent(
          journeyId: 'j-1',
          status: JourneyStatus.unmatched,
          changedAt: DateTime.utc(2026, 11, 28, 10, 40),
        ),
      );
    });
  });
}
