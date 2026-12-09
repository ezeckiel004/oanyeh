import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_entities.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_enums.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_policy.dart';
import 'package:oanyeh/features/revelation/domain/entities/revelation_realtime_event.dart';

void main() {
  group('RevelationPolicy', () {
    test('clampTierNumber bounds values between 1 and totalTiers', () {
      expect(RevelationPolicy.clampTierNumber(0), 1);
      expect(RevelationPolicy.clampTierNumber(-3), 1);
      expect(RevelationPolicy.clampTierNumber(3), 3);
      expect(RevelationPolicy.clampTierNumber(9, totalTiers: 5), 5);
      expect(RevelationPolicy.clampTierNumber(4, totalTiers: 0), 1);
    });

    test('clampConvergencePercentage bounds values between 0 and 100', () {
      expect(RevelationPolicy.clampConvergencePercentage(null), 0);
      expect(RevelationPolicy.clampConvergencePercentage(-10), 0);
      expect(RevelationPolicy.clampConvergencePercentage(75), 75);
      expect(RevelationPolicy.clampConvergencePercentage(140), 100);
    });

    test('canAdvanceToNextTier enforces R2 unlock and active journey status', () {
      final unlocked = TierRevelation(
        journeyId: 'j-1',
        tierNumber: 3,
        totalTiers: 5,
        revealedAt: DateTime.utc(2026, 11, 28),
        nextTierUnlocked: true,
        nextTierNumber: 4,
        items: const <RevealedQuestionPair>[],
      );
      final locked = TierRevelation(
        journeyId: 'j-1',
        tierNumber: 3,
        totalTiers: 5,
        revealedAt: DateTime.utc(2026, 11, 28),
        nextTierUnlocked: false,
        items: const <RevealedQuestionPair>[],
      );
      final tier5 = TierRevelation(
        journeyId: 'j-1',
        tierNumber: 5,
        totalTiers: 5,
        revealedAt: DateTime.utc(2026, 11, 28),
        nextTierUnlocked: false,
        items: const <RevealedQuestionPair>[],
      );

      expect(RevelationPolicy.canAdvanceToNextTier(null), isFalse);
      expect(RevelationPolicy.canAdvanceToNextTier(unlocked), isTrue);
      expect(
        RevelationPolicy.canAdvanceToNextTier(
          unlocked,
          journeyStatus: RevelationJourneyStatus.blocked,
        ),
        isFalse,
      );
      expect(
        RevelationPolicy.canAdvanceToNextTier(
          unlocked,
          journeyStatus: RevelationJourneyStatus.unmatched,
        ),
        isFalse,
      );
      expect(RevelationPolicy.canAdvanceToNextTier(locked), isFalse);
      expect(RevelationPolicy.resolveNextTierNumber(unlocked), 4);
      expect(RevelationPolicy.resolveNextTierNumber(locked), 4);
      expect(RevelationPolicy.isFinalTierCompleted(null), isFalse);
      expect(RevelationPolicy.isFinalTierCompleted(locked), isFalse);
      expect(RevelationPolicy.isFinalTierCompleted(tier5), isTrue);
    });

    test('isSummaryPending and resolveAnswerDisplay normalize values', () {
      const pending = TierSummary(
        journeyId: 'j-1',
        tierNumber: 1,
        status: RevelationSummaryStatus.pending,
        source: RevelationSummarySource.heuristicFallback,
        sharedPoints: <String>[],
        topicsToExplore: <String>[],
        suggestedIcebreakers: <String>[],
      );
      const ready = TierSummary(
        journeyId: 'j-1',
        tierNumber: 1,
        status: RevelationSummaryStatus.ready,
        source: RevelationSummarySource.aiExternal,
        sharedPoints: <String>[],
        topicsToExplore: <String>[],
        suggestedIcebreakers: <String>[],
        convergencePercentage: 75,
      );

      expect(RevelationPolicy.isSummaryPending(null), isFalse);
      expect(RevelationPolicy.isSummaryPending(pending), isTrue);
      expect(RevelationPolicy.isSummaryPending(ready), isFalse);

      final withBoth = RevelationPolicy.resolveAnswerDisplay(
        RevealedAnswer(
          answerId: 'a-1',
          selectedOptionKey: 'respect',
          selectedOptionLabel: 'Respect',
          textResponse: '  Le respect avant tout  ',
          submittedAt: DateTime.utc(2026, 11, 28),
        ),
      );
      expect(withBoth.optionLabel, 'Respect');
      expect(withBoth.textResponse, 'Le respect avant tout');

      final keyFallback = RevelationPolicy.resolveAnswerDisplay(
        RevealedAnswer(
          answerId: 'a-2',
          selectedOptionKey: 'communication',
          selectedOptionLabel: ' ',
          textResponse: '   ',
          submittedAt: DateTime.utc(2026, 11, 28),
        ),
      );
      expect(keyFallback.optionLabel, 'communication');
      expect(keyFallback.textResponse, isNull);
    });
  });

  group('Revelation domain entities & realtime events value equality', () {
    test('entities and realtime events implement equality and hashCode', () {
      final t = DateTime.utc(2026, 11, 28, 12);
      final ans1 = RevealedAnswer(
        answerId: 'a-1',
        selectedOptionKey: 'respect',
        selectedOptionLabel: 'Respect',
        textResponse: 'Essentiel.',
        submittedAt: t,
      );
      final ans2 = RevealedAnswer(
        answerId: 'a-1',
        selectedOptionKey: 'respect',
        selectedOptionLabel: 'Respect',
        textResponse: 'Essentiel.',
        submittedAt: t,
      );
      expect(ans1, ans2);
      expect(ans1.hashCode, ans2.hashCode);

      final pair1 = RevealedQuestionPair(
        journeyQuestionId: 'q-1',
        orderIndex: 1,
        category: RevelationQuestionCategory.coreValues,
        promptText: 'Prompt',
        myAnswer: ans1,
        partnerAnswer: ans2,
      );
      final pair2 = RevealedQuestionPair(
        journeyQuestionId: 'q-1',
        orderIndex: 1,
        category: RevelationQuestionCategory.coreValues,
        promptText: 'Prompt',
        myAnswer: ans1,
        partnerAnswer: ans2,
      );
      expect(pair1, pair2);
      expect(pair1.hashCode, pair2.hashCode);

      final rev1 = TierRevelation(
        journeyId: 'j-1',
        tierNumber: 3,
        totalTiers: 5,
        revealedAt: t,
        nextTierUnlocked: true,
        nextTierNumber: 4,
        items: <RevealedQuestionPair>[pair1],
      );
      final rev2 = TierRevelation(
        journeyId: 'j-1',
        tierNumber: 3,
        totalTiers: 5,
        revealedAt: t,
        nextTierUnlocked: true,
        nextTierNumber: 4,
        items: <RevealedQuestionPair>[pair2],
      );
      expect(rev1, rev2);
      expect(rev1.hashCode, rev2.hashCode);

      final sum1 = TierSummary(
        journeyId: 'j-1',
        tierNumber: 3,
        status: RevelationSummaryStatus.ready,
        source: RevelationSummarySource.aiExternal,
        headline: 'Beaucoup en commun',
        summaryText: 'Vous valorisez le dialogue.',
        sharedPoints: const <String>['Écoute'],
        topicsToExplore: const <String>['Famille'],
        suggestedIcebreakers: const <String>['Parlez de vos projets'],
        convergencePercentage: 75,
        generatedAt: t,
      );
      final sum2 = TierSummary(
        journeyId: 'j-1',
        tierNumber: 3,
        status: RevelationSummaryStatus.ready,
        source: RevelationSummarySource.aiExternal,
        headline: 'Beaucoup en commun',
        summaryText: 'Vous valorisez le dialogue.',
        sharedPoints: const <String>['Écoute'],
        topicsToExplore: const <String>['Famille'],
        suggestedIcebreakers: const <String>['Parlez de vos projets'],
        convergencePercentage: 75,
        generatedAt: t,
      );
      expect(sum1, sum2);
      expect(sum1.hashCode, sum2.hashCode);

      const p1 = RevelationParticipants(
        myDisplayName: 'Sarah',
        partnerDisplayName: 'David',
        journeyStatus: RevelationJourneyStatus.active,
      );
      const p2 = RevelationParticipants(
        myDisplayName: 'Sarah',
        partnerDisplayName: 'David',
        journeyStatus: RevelationJourneyStatus.active,
      );
      expect(p1, p2);
      expect(p1.hashCode, p2.hashCode);

      final ev1 = SummaryReadyRealtimeEvent(
        journeyId: 'j-1',
        tierNumber: 3,
        summaryStatus: RevelationSummaryStatus.ready,
        readyAt: t,
      );
      final ev2 = SummaryReadyRealtimeEvent(
        journeyId: 'j-1',
        tierNumber: 3,
        summaryStatus: RevelationSummaryStatus.ready,
        readyAt: t,
      );
      expect(ev1, ev2);
      expect(ev1.hashCode, ev2.hashCode);

      final st1 = RevelationStatusChangedRealtimeEvent(
        journeyId: 'j-1',
        status: RevelationJourneyStatus.blocked,
        changedAt: t,
      );
      final st2 = RevelationStatusChangedRealtimeEvent(
        journeyId: 'j-1',
        status: RevelationJourneyStatus.blocked,
        changedAt: t,
      );
      expect(st1, st2);
      expect(st1.hashCode, st2.hashCode);
    });
  });
}
