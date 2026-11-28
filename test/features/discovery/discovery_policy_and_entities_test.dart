import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/features/discovery/domain/entities/daily_suggestion.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_enums.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_policy.dart';
import 'package:oanyeh/features/discovery/domain/entities/discovery_reference_labels.dart';
import 'package:oanyeh/features/discovery/domain/entities/match_entities.dart';
import 'package:oanyeh/features/discovery/domain/entities/partner_profile_summary.dart';

void main() {
  group('DiscoveryPolicy & domain entities', () {
    const basePartner = PartnerProfileSummary(
      userId: '22222222-2222-4222-8222-222222222222',
      displayName: 'David',
      age: 31,
      city: 'Lyon',
      countryCode: 'FR',
      distanceKm: 12,
      bio: 'Passionné de musique et de randonnée.',
      relationshipMode: DiscoveryRelationshipMode.both,
      faithPreference: DiscoveryFaithPreference.withFaith,
      intentions: <String>['serious_relationship'],
      values: <String>['honesty', 'kindness'],
    );

    test('clampRadiusKm clamps values between 5 and 500', () {
      expect(DiscoveryPolicy.clampRadiusKm(1), DiscoveryPolicy.minRadiusKm);
      expect(DiscoveryPolicy.clampRadiusKm(50), 50);
      expect(DiscoveryPolicy.clampRadiusKm(999), DiscoveryPolicy.maxRadiusKm);
    });

    test('requiresModeChoice, compatibleModesFor and defaultModeFor handle all modes', () {
      expect(
        DiscoveryPolicy.requiresModeChoice(DiscoveryRelationshipMode.both),
        isTrue,
      );
      expect(
        DiscoveryPolicy.requiresModeChoice(DiscoveryRelationshipMode.dating),
        isFalse,
      );
      expect(
        DiscoveryPolicy.requiresModeChoice(DiscoveryRelationshipMode.friendship),
        isFalse,
      );

      expect(
        DiscoveryPolicy.compatibleModesFor(DiscoveryRelationshipMode.dating),
        const <DiscoveryMatchMode>[DiscoveryMatchMode.dating],
      );
      expect(
        DiscoveryPolicy.compatibleModesFor(
          DiscoveryRelationshipMode.friendship,
        ),
        const <DiscoveryMatchMode>[DiscoveryMatchMode.friendship],
      );
      expect(
        DiscoveryPolicy.compatibleModesFor(DiscoveryRelationshipMode.both),
        const <DiscoveryMatchMode>[
          DiscoveryMatchMode.dating,
          DiscoveryMatchMode.friendship,
        ],
      );
      expect(
        DiscoveryPolicy.compatibleModesFor(DiscoveryRelationshipMode.unknown),
        const <DiscoveryMatchMode>[
          DiscoveryMatchMode.dating,
          DiscoveryMatchMode.friendship,
        ],
      );

      expect(
        DiscoveryPolicy.defaultModeFor(DiscoveryRelationshipMode.friendship),
        DiscoveryMatchMode.friendship,
      );
      expect(
        DiscoveryPolicy.defaultModeFor(DiscoveryRelationshipMode.dating),
        DiscoveryMatchMode.dating,
      );
      expect(
        DiscoveryPolicy.defaultModeFor(DiscoveryRelationshipMode.both),
        DiscoveryMatchMode.dating,
      );
    });

    test('compatibleModesForPair, requiresModeChoiceForPair and defaultModeForPair compute myMode ∩ partnerMode', () {
      // myMode = DATING, partner = BOTH -> [DATING], no dialog needed
      expect(
        DiscoveryPolicy.compatibleModesForPair(
          myMode: DiscoveryRelationshipMode.dating,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        const <DiscoveryMatchMode>[DiscoveryMatchMode.dating],
      );
      expect(
        DiscoveryPolicy.requiresModeChoiceForPair(
          myMode: DiscoveryRelationshipMode.dating,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        isFalse,
      );
      expect(
        DiscoveryPolicy.defaultModeForPair(
          myMode: DiscoveryRelationshipMode.dating,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        DiscoveryMatchMode.dating,
      );

      // myMode = FRIENDSHIP, partner = BOTH -> [FRIENDSHIP], no dialog needed
      expect(
        DiscoveryPolicy.compatibleModesForPair(
          myMode: DiscoveryRelationshipMode.friendship,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        const <DiscoveryMatchMode>[DiscoveryMatchMode.friendship],
      );
      expect(
        DiscoveryPolicy.requiresModeChoiceForPair(
          myMode: DiscoveryRelationshipMode.friendship,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        isFalse,
      );
      expect(
        DiscoveryPolicy.defaultModeForPair(
          myMode: DiscoveryRelationshipMode.friendship,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        DiscoveryMatchMode.friendship,
      );

      // myMode = BOTH, partner = BOTH -> [DATING, FRIENDSHIP], dialog required
      expect(
        DiscoveryPolicy.requiresModeChoiceForPair(
          myMode: DiscoveryRelationshipMode.both,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        isTrue,
      );

      // Fallback when myMode is null or disjoint from partnerMode
      expect(
        DiscoveryPolicy.compatibleModesForPair(
          myMode: null,
          partnerMode: DiscoveryRelationshipMode.both,
        ),
        const <DiscoveryMatchMode>[
          DiscoveryMatchMode.dating,
          DiscoveryMatchMode.friendship,
        ],
      );
      expect(
        DiscoveryPolicy.compatibleModesForPair(
          myMode: DiscoveryRelationshipMode.dating,
          partnerMode: DiscoveryRelationshipMode.friendship,
        ),
        const <DiscoveryMatchMode>[DiscoveryMatchMode.friendship],
      );
    });

    test('DiscoveryReferenceLabels translates known keys and falls back to raw text', () {
      const labels = DiscoveryReferenceLabels(
        intentions: <String, String>{
          'serious_relationship': 'Relation sérieuse',
        },
        values: <String, String>{
          'honesty': 'Honnêteté',
        },
      );
      const sameLabels = DiscoveryReferenceLabels(
        intentions: <String, String>{
          'serious_relationship': 'Relation sérieuse',
        },
        values: <String, String>{
          'honesty': 'Honnêteté',
        },
      );

      expect(labels.resolveIntention('serious_relationship'), 'Relation sérieuse');
      expect(labels.resolveIntention('Amitié sincère'), 'Amitié sincère');
      expect(labels.resolveValue('honesty'), 'Honnêteté');
      expect(labels.resolveValue('Bienveillance'), 'Bienveillance');
      expect(labels, sameLabels);
      expect(labels.hashCode, sameLabels.hashCode);
    });

    test('isQuotaExhausted only returns true when remainingQuota <= 0 and no undecided items remain', () {
      final undecided = DailySuggestion(
        suggestionId: 'sug-1',
        rank: 1,
        reasonTags: const <String>['Valeurs partagées'],
        decided: false,
        profile: basePartner,
      );

      expect(
        DiscoveryPolicy.isQuotaExhausted(
          remainingQuota: 0,
          undecidedItems: const <DailySuggestion>[],
        ),
        isTrue,
      );
      expect(
        DiscoveryPolicy.isQuotaExhausted(
          remainingQuota: 0,
          undecidedItems: <DailySuggestion>[undecided],
        ),
        isFalse,
      );
      expect(
        DiscoveryPolicy.isQuotaExhausted(
          remainingQuota: 2,
          undecidedItems: const <DailySuggestion>[],
        ),
        isFalse,
      );
    });

    test('PartnerProfileSummary supports initials, copyWith, equality and hashCode', () {
      expect(basePartner.initials, 'D');
      expect(basePartner.copyWith(displayName: ' ').initials, '?');

      final cleared = basePartner.copyWith(
        clearCity: true,
        clearDistanceKm: true,
        clearBio: true,
        clearAvatarUrl: true,
        displayName: 'Samuel',
      );
      expect(cleared.city, isNull);
      expect(cleared.distanceKm, isNull);
      expect(cleared.bio, isNull);
      expect(cleared.avatarUrl, isNull);
      expect(cleared.displayName, 'Samuel');

      final duplicate = basePartner.copyWith();
      expect(duplicate, basePartner);
      expect(duplicate.hashCode, basePartner.hashCode);
      expect(cleared == basePartner, isFalse);
    });

    test('DailySuggestion, DailySuggestionsPage and DiscoveryPagination value equality', () {
      const pagination = DiscoveryPagination(
        page: 1,
        limit: 20,
        total: 25,
        totalPages: 2,
      );
      expect(pagination.hasNextPage, isTrue);
      expect(
        pagination,
        const DiscoveryPagination(page: 1, limit: 20, total: 25, totalPages: 2),
      );
      expect(
        pagination.hashCode,
        const DiscoveryPagination(page: 1, limit: 20, total: 25, totalPages: 2)
            .hashCode,
      );
      expect(
        const DiscoveryPagination(page: 2, limit: 20, total: 25, totalPages: 2)
            .hasNextPage,
        isFalse,
      );

      final suggestion = DailySuggestion(
        suggestionId: 'sug-1',
        rank: 1,
        reasonTags: const <String>['Lyon', 'Honnêteté'],
        decided: false,
        profile: basePartner,
      );
      final decidedSuggestion = suggestion.copyWith(decided: true);
      expect(decidedSuggestion.decided, isTrue);
      expect(suggestion == decidedSuggestion, isFalse);
      expect(suggestion, suggestion.copyWith());
      expect(suggestion.hashCode, suggestion.copyWith().hashCode);

      final page = DailySuggestionsPage(
        suggestionDateUtc: DateTime.utc(2026, 11, 28),
        dailyLimit: 5,
        remainingQuota: 4,
        items: <DailySuggestion>[suggestion],
        pagination: pagination,
      );
      final samePage = DailySuggestionsPage(
        suggestionDateUtc: DateTime.utc(2026, 11, 28),
        dailyLimit: 5,
        remainingQuota: 4,
        items: <DailySuggestion>[suggestion],
        pagination: pagination,
      );
      expect(page, samePage);
      expect(page.hashCode, samePage.hashCode);
    });

    test('Match entities support equality and hashCode', () {
      const input = SubmitDecisionInput(
        targetUserId: '22222222-2222-4222-8222-222222222222',
        decision: DiscoveryDecisionType.interested,
        mode: DiscoveryMatchMode.dating,
      );
      expect(
        input,
        const SubmitDecisionInput(
          targetUserId: '22222222-2222-4222-8222-222222222222',
          decision: DiscoveryDecisionType.interested,
          mode: DiscoveryMatchMode.dating,
        ),
      );
      expect(input.hashCode, isNotNull);

      const outcome = DecisionOutcome(
        decision: DiscoveryDecisionType.interested,
        isMutualMatch: true,
        matchId: 'match-1',
        journeyId: 'journey-1',
        conversationId: 'conv-1',
      );
      expect(
        outcome,
        const DecisionOutcome(
          decision: DiscoveryDecisionType.interested,
          isMutualMatch: true,
          matchId: 'match-1',
          journeyId: 'journey-1',
          conversationId: 'conv-1',
        ),
      );
      expect(outcome.hashCode, isNotNull);

      final match = MatchItem(
        matchId: 'match-1',
        journeyId: 'journey-1',
        conversationId: 'conv-1',
        effectiveMode: DiscoveryMatchMode.dating,
        status: DiscoveryMatchStatus.active,
        matchedAt: DateTime.utc(2026, 11, 28, 12),
        partner: basePartner,
      );
      final matchList = MatchListPage(
        items: <MatchItem>[match],
        pagination: const DiscoveryPagination(
          page: 1,
          limit: 20,
          total: 1,
          totalPages: 1,
        ),
      );
      expect(match, matchList.items.single);
      expect(match.hashCode, matchList.items.single.hashCode);
      expect(matchList.hashCode, isNotNull);

      const celebration = MutualMatchCelebration(
        partner: basePartner,
        mode: DiscoveryMatchMode.dating,
        matchId: 'match-1',
        journeyId: 'journey-1',
        conversationId: 'conv-1',
      );
      expect(
        celebration,
        const MutualMatchCelebration(
          partner: basePartner,
          mode: DiscoveryMatchMode.dating,
          matchId: 'match-1',
          journeyId: 'journey-1',
          conversationId: 'conv-1',
        ),
      );
      expect(celebration.hashCode, isNotNull);
    });
  });
}
