import 'package:oanyeh_api/oanyeh_api.dart';

import '../../domain/entities/daily_suggestion.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_reference_labels.dart';
import '../../domain/entities/match_entities.dart';
import '../../domain/entities/partner_profile_summary.dart';

/// Maps OpenAPI matching DTOs (`oanyeh_api`) to pure discovery domain entities.
abstract final class DiscoveryMapper {
  static LocationFilterMode toApiLocationMode(DiscoveryLocationMode mode) {
    return switch (mode) {
      DiscoveryLocationMode.country => LocationFilterMode.COUNTRY,
      DiscoveryLocationMode.radius => LocationFilterMode.RADIUS,
      DiscoveryLocationMode.unknown => LocationFilterMode.COUNTRY,
    };
  }

  static DiscoveryLocationMode mapLocationMode(LocationFilterMode mode) {
    return switch (mode) {
      LocationFilterMode.COUNTRY => DiscoveryLocationMode.country,
      LocationFilterMode.RADIUS => DiscoveryLocationMode.radius,
      LocationFilterMode.unknownDefaultOpenApi => DiscoveryLocationMode.unknown,
    };
  }

  static DecisionType toApiDecisionType(DiscoveryDecisionType decision) {
    return switch (decision) {
      DiscoveryDecisionType.interested => DecisionType.INTERESTED,
      DiscoveryDecisionType.pass => DecisionType.PASS,
      DiscoveryDecisionType.unknown => DecisionType.PASS,
    };
  }

  static DiscoveryDecisionType mapDecisionType(DecisionType decision) {
    return switch (decision) {
      DecisionType.INTERESTED => DiscoveryDecisionType.interested,
      DecisionType.PASS => DiscoveryDecisionType.pass,
      DecisionType.unknownDefaultOpenApi => DiscoveryDecisionType.unknown,
    };
  }

  static MatchMode toApiMatchMode(DiscoveryMatchMode mode) {
    return switch (mode) {
      DiscoveryMatchMode.dating => MatchMode.DATING,
      DiscoveryMatchMode.friendship => MatchMode.FRIENDSHIP,
      DiscoveryMatchMode.unknown => MatchMode.DATING,
    };
  }

  static DiscoveryMatchMode mapMatchMode(MatchMode mode) {
    return switch (mode) {
      MatchMode.DATING => DiscoveryMatchMode.dating,
      MatchMode.FRIENDSHIP => DiscoveryMatchMode.friendship,
      MatchMode.unknownDefaultOpenApi => DiscoveryMatchMode.unknown,
    };
  }

  static DiscoveryRelationshipMode mapRelationshipMode(RelationshipMode mode) {
    return switch (mode) {
      RelationshipMode.DATING => DiscoveryRelationshipMode.dating,
      RelationshipMode.FRIENDSHIP => DiscoveryRelationshipMode.friendship,
      RelationshipMode.BOTH => DiscoveryRelationshipMode.both,
      RelationshipMode.unknownDefaultOpenApi =>
        DiscoveryRelationshipMode.unknown,
    };
  }

  static DiscoveryFaithPreference mapFaithPreference(FaithPreference faith) {
    return switch (faith) {
      FaithPreference.WITH_FAITH => DiscoveryFaithPreference.withFaith,
      FaithPreference.WITHOUT_FAITH => DiscoveryFaithPreference.withoutFaith,
      FaithPreference.unknownDefaultOpenApi => DiscoveryFaithPreference.unknown,
    };
  }

  static DiscoveryMatchStatus mapMatchStatus(MatchStatus status) {
    return switch (status) {
      MatchStatus.ACTIVE => DiscoveryMatchStatus.active,
      MatchStatus.UNMATCHED => DiscoveryMatchStatus.unmatched,
      MatchStatus.BLOCKED => DiscoveryMatchStatus.blocked,
      MatchStatus.unknownDefaultOpenApi => DiscoveryMatchStatus.unknown,
    };
  }

  static DiscoveryPagination toPagination(PagePaginationMeta dto) {
    return DiscoveryPagination(
      page: dto.page,
      limit: dto.limit,
      total: dto.total,
      totalPages: dto.totalPages,
    );
  }

  static PartnerProfileSummary toPartnerSummary(
    PublicPartnerProfileSummary dto,
  ) {
    return PartnerProfileSummary(
      userId: dto.userId,
      displayName: dto.displayName,
      age: dto.age,
      city: dto.city,
      countryCode: dto.countryCode,
      distanceKm: dto.distanceKm,
      bio: dto.bio,
      avatarUrl: dto.avatarUrl,
      relationshipMode: mapRelationshipMode(dto.relationshipMode),
      faithPreference: mapFaithPreference(dto.faithPreference),
      intentions: List<String>.unmodifiable(dto.intentions),
      values: List<String>.unmodifiable(dto.values),
    );
  }

  static DailySuggestion toDailySuggestion(DailySuggestionItem dto) {
    return DailySuggestion(
      suggestionId: dto.suggestionId,
      rank: dto.rank,
      reasonTags: List<String>.unmodifiable(dto.reasonTags),
      decided: dto.decided,
      profile: toPartnerSummary(dto.profile),
    );
  }

  static DailySuggestionsPage toDailySuggestionsPage(
    DailySuggestionsResponse dto,
  ) {
    return DailySuggestionsPage(
      suggestionDateUtc: dto.suggestionDateUtc,
      dailyLimit: dto.dailyLimit,
      remainingQuota: dto.remainingQuota,
      items: dto.items.map(toDailySuggestion).toList(growable: false),
      pagination: toPagination(dto.pagination),
    );
  }

  static SubmitDecisionRequest toSubmitDecisionRequest(
    SubmitDecisionInput input,
  ) {
    return SubmitDecisionRequest(
      targetUserId: input.targetUserId,
      decision: toApiDecisionType(input.decision),
      mode: toApiMatchMode(input.mode),
    );
  }

  static DecisionOutcome toDecisionOutcome(SubmitDecisionResponse dto) {
    return DecisionOutcome(
      decision: mapDecisionType(dto.decision),
      isMutualMatch: dto.isMutualMatch,
      matchId: dto.matchId,
      journeyId: dto.journeyId,
      conversationId: dto.conversationId,
    );
  }

  static MatchItem toMatchItem(MatchItemView dto) {
    return MatchItem(
      matchId: dto.matchId,
      journeyId: dto.journeyId,
      conversationId: dto.conversationId,
      effectiveMode: mapMatchMode(dto.effectiveMode),
      status: mapMatchStatus(dto.status),
      matchedAt: dto.matchedAt,
      partner: toPartnerSummary(dto.partner),
    );
  }

  static MatchListPage toMatchListPage(MatchListResponse dto) {
    return MatchListPage(
      items: dto.items.map(toMatchItem).toList(growable: false),
      pagination: toPagination(dto.pagination),
    );
  }

  static DiscoveryReferenceLabels toReferenceLabels(
    ProfileReferenceDataResponse dto,
  ) {
    return DiscoveryReferenceLabels(
      intentions: Map<String, String>.unmodifiable(<String, String>{
        for (final item in dto.intentions) item.key: item.label,
      }),
      values: Map<String, String>.unmodifiable(<String, String>{
        for (final item in dto.values) item.key: item.label,
      }),
    );
  }
}
