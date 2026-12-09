import 'package:oanyeh_api/oanyeh_api.dart' as api;

import '../../domain/entities/journey_entities.dart';
import '../../domain/entities/journey_enums.dart';
import '../../domain/entities/journey_realtime_event.dart';

/// Maps OpenAPI `oanyeh_api` journey/answer DTOs and WebSocket payloads to pure
/// journey domain entities (strictly preserving R1).
abstract final class JourneyMapper {
  static JourneyMode mapMode(api.MatchMode mode) {
    return switch (mode) {
      api.MatchMode.DATING => JourneyMode.dating,
      api.MatchMode.FRIENDSHIP => JourneyMode.friendship,
      api.MatchMode.unknownDefaultOpenApi => JourneyMode.unknown,
    };
  }

  static JourneyFaithMode mapFaithMode(api.FaithPreference faith) {
    return switch (faith) {
      api.FaithPreference.WITH_FAITH => JourneyFaithMode.withFaith,
      api.FaithPreference.WITHOUT_FAITH => JourneyFaithMode.withoutFaith,
      api.FaithPreference.unknownDefaultOpenApi => JourneyFaithMode.unknown,
    };
  }

  static JourneyStatus mapJourneyStatus(api.JourneyStatus status) {
    return switch (status) {
      api.JourneyStatus.ACTIVE => JourneyStatus.active,
      api.JourneyStatus.COMPLETED => JourneyStatus.completed,
      api.JourneyStatus.UNMATCHED => JourneyStatus.unmatched,
      api.JourneyStatus.BLOCKED => JourneyStatus.blocked,
      api.JourneyStatus.unknownDefaultOpenApi => JourneyStatus.unknown,
    };
  }

  static TierStatus mapTierStatus(api.TierStatus status) {
    return switch (status) {
      api.TierStatus.LOCKED => TierStatus.locked,
      api.TierStatus.IN_PROGRESS => TierStatus.inProgress,
      api.TierStatus.COMPLETED => TierStatus.completed,
      api.TierStatus.unknownDefaultOpenApi => TierStatus.unknown,
    };
  }

  static QuestionCategory mapCategory(api.QuestionCategory category) {
    return switch (category) {
      api.QuestionCategory.DAILY_LIFE => QuestionCategory.dailyLife,
      api.QuestionCategory.VALUES => QuestionCategory.coreValues,
      api.QuestionCategory.COMMUNICATION => QuestionCategory.communication,
      api.QuestionCategory.RELATIONSHIP_VISION =>
        QuestionCategory.relationshipVision,
      api.QuestionCategory.FAITH_AND_MEANING =>
        QuestionCategory.faithAndMeaning,
      api.QuestionCategory.FUTURE_PLANS => QuestionCategory.futurePlans,
      api.QuestionCategory.unknownDefaultOpenApi => QuestionCategory.unknown,
    };
  }

  static JourneyQuestionType mapQuestionType(api.QuestionType type) {
    return switch (type) {
      api.QuestionType.CHOICE_WITH_NOTE => JourneyQuestionType.choiceWithNote,
      api.QuestionType.SINGLE_CHOICE => JourneyQuestionType.singleChoice,
      api.QuestionType.OPEN_TEXT => JourneyQuestionType.openText,
      api.QuestionType.unknownDefaultOpenApi => JourneyQuestionType.unknown,
    };
  }

  static JourneyPagination toPagination(api.PagePaginationMeta dto) {
    return JourneyPagination(
      page: dto.page,
      limit: dto.limit,
      total: dto.total,
      totalPages: dto.totalPages,
    );
  }

  static JourneyPartnerSummary toPartnerSummary(
    api.PublicPartnerProfileSummary dto,
  ) {
    return JourneyPartnerSummary(
      userId: dto.userId,
      displayName: dto.displayName,
      age: dto.age,
      city: dto.city,
      countryCode: dto.countryCode,
      avatarUrl: dto.avatarUrl,
      faithPreference: mapFaithMode(dto.faithPreference),
    );
  }

  static JourneyTierBadge toTierBadge(api.JourneyTierSummaryBadge dto) {
    return JourneyTierBadge(
      tierNumber: dto.tierNumber,
      status: mapTierStatus(dto.status),
      questionsCount: dto.questionsCount,
      myAnsweredCount: dto.myAnsweredCount,
      partnerAnsweredCount: dto.partnerAnsweredCount,
      isRevealed: dto.isRevealed,
      unlockedAt: dto.unlockedAt,
      completedAt: dto.completedAt,
    );
  }

  static JourneyListItem toJourneyListItem(api.JourneyListItemView dto) {
    return JourneyListItem(
      journeyId: dto.journeyId,
      matchId: dto.matchId,
      mode: mapMode(dto.mode),
      faithMode: mapFaithMode(dto.faithMode),
      status: mapJourneyStatus(dto.status),
      currentTierNumber: dto.currentTierNumber,
      totalTiers: dto.totalTiers,
      partner: toPartnerSummary(dto.partner),
      startedAt: dto.startedAt,
      completedAt: dto.completedAt,
    );
  }

  static JourneyListPage toJourneyListPage(api.JourneyListResponse dto) {
    return JourneyListPage(
      items: dto.items.map(toJourneyListItem).toList(growable: false),
      pagination: toPagination(dto.pagination),
    );
  }

  static JourneyDetail toJourneyDetail(api.JourneyDetailResponse dto) {
    return JourneyDetail(
      journeyId: dto.journeyId,
      matchId: dto.matchId,
      mode: mapMode(dto.mode),
      faithMode: mapFaithMode(dto.faithMode),
      status: mapJourneyStatus(dto.status),
      currentTierNumber: dto.currentTierNumber,
      totalTiers: dto.totalTiers,
      partner: toPartnerSummary(dto.partner),
      tiers: dto.tiers.map(toTierBadge).toList(growable: false),
      startedAt: dto.startedAt,
      completedAt: dto.completedAt,
    );
  }

  static QuestionOption toQuestionOption(api.QuestionOptionView dto) {
    return QuestionOption(
      optionKey: dto.optionKey,
      label: dto.label,
      orderIndex: dto.orderIndex,
    );
  }

  static MyQuestionAnswer toMyAnswer(api.AnswerPublicView dto) {
    return MyQuestionAnswer(
      answerId: dto.answerId,
      selectedOptionKey: dto.selectedOptionKey,
      selectedOptionLabel: dto.selectedOptionLabel,
      textResponse: dto.textResponse,
      submittedAt: dto.submittedAt,
    );
  }

  static TierQuestion toTierQuestion(api.TierQuestionView dto) {
    final sortedOptions = dto.options.map(toQuestionOption).toList()
      ..sort(
        (QuestionOption a, QuestionOption b) =>
            a.orderIndex.compareTo(b.orderIndex),
      );
    return TierQuestion(
      journeyQuestionId: dto.journeyQuestionId,
      orderIndex: dto.orderIndex,
      category: mapCategory(dto.category),
      questionType: mapQuestionType(dto.questionType),
      promptText: dto.promptText,
      helperText: dto.helperText,
      options: List<QuestionOption>.unmodifiable(sortedOptions),
      myAnswer: dto.myAnswer == null ? null : toMyAnswer(dto.myAnswer!),
      partnerHasAnswered: dto.partnerHasAnswered,
    );
  }

  static TierDetail toTierDetail(api.TierDetailResponse dto) {
    final sortedQuestions = dto.questions.map(toTierQuestion).toList()
      ..sort(
        (TierQuestion a, TierQuestion b) =>
            a.orderIndex.compareTo(b.orderIndex),
      );
    return TierDetail(
      journeyId: dto.journeyId,
      tierNumber: dto.tierNumber,
      totalTiers: dto.totalTiers,
      status: mapTierStatus(dto.status),
      isRevealed: dto.isRevealed,
      myAnsweredCount: dto.myAnsweredCount,
      partnerAnsweredCount: dto.partnerAnsweredCount,
      totalQuestions: dto.totalQuestions,
      summaryAvailable: dto.summaryAvailable,
      questions: List<TierQuestion>.unmodifiable(sortedQuestions),
    );
  }

  static api.SubmitAnswerRequest toSubmitAnswerRequest(SubmitAnswerInput input) {
    return api.SubmitAnswerRequest(
      selectedOptionKey: input.selectedOptionKey,
      textResponse: input.textResponse,
    );
  }

  static SubmitAnswerOutcome toSubmitAnswerOutcome(
    api.SubmitAnswerResponse dto,
  ) {
    return SubmitAnswerOutcome(
      myAnswer: toMyAnswer(dto.myAnswer),
      tierNumber: dto.tierNumber,
      tierStatus: mapTierStatus(dto.tierStatus),
      myAnsweredCount: dto.myAnsweredCount,
      totalQuestions: dto.totalQuestions,
      justRevealed: dto.justRevealed,
      nextTierUnlocked: dto.nextTierUnlocked,
      unlockedTierNumber: dto.unlockedTierNumber,
    );
  }

  static JourneyMyIdentity toMyIdentity(api.MyProfileResponse dto) {
    return JourneyMyIdentity(
      displayName: dto.displayName,
      avatarUrl: dto.avatarUrl,
    );
  }

  /// Parses `journey.partner_answered` WebSocket payload (R1: numeric progress only).
  static PartnerAnsweredRealtimeEvent? parsePartnerAnsweredEvent(dynamic raw) {
    final map = _asStringMap(raw);
    if (map == null) {
      return null;
    }
    final journeyId = map['journeyId']?.toString();
    final tierNumber = _asInt(map['tierNumber']);
    final actorAnsweredCount = _asInt(map['actorAnsweredCount']);
    final totalQuestions = _asInt(map['totalQuestions']);
    final actorCompletedTier = map['actorCompletedTier'] as bool?;
    final occurredAt = _asDateTime(map['occurredAt']);

    if (journeyId == null ||
        journeyId.isEmpty ||
        tierNumber == null ||
        actorAnsweredCount == null ||
        totalQuestions == null) {
      return null;
    }

    return PartnerAnsweredRealtimeEvent(
      journeyId: journeyId,
      tierNumber: tierNumber,
      actorAnsweredCount: actorAnsweredCount,
      totalQuestions: totalQuestions,
      actorCompletedTier: actorCompletedTier ?? false,
      occurredAt: occurredAt ?? DateTime.now().toUtc(),
    );
  }

  /// Parses `journey.tier_revealed` WebSocket payload (R1: reveal trigger only).
  static TierRevealedRealtimeEvent? parseTierRevealedEvent(dynamic raw) {
    final map = _asStringMap(raw);
    if (map == null) {
      return null;
    }
    final journeyId = map['journeyId']?.toString();
    final tierNumber = _asInt(map['tierNumber']);
    if (journeyId == null || journeyId.isEmpty || tierNumber == null) {
      return null;
    }

    return TierRevealedRealtimeEvent(
      journeyId: journeyId,
      tierNumber: tierNumber,
      unlockedTierNumber: _asInt(map['unlockedTierNumber']),
      journeyCompleted: (map['journeyCompleted'] as bool?) ?? false,
      summaryStatus: _parseSummaryStatus(map['summaryStatus']?.toString()),
      revealedAt: _asDateTime(map['revealedAt']) ?? DateTime.now().toUtc(),
    );
  }

  /// Parses `journey.status_changed` WebSocket payload.
  static JourneyStatusChangedRealtimeEvent? parseStatusChangedEvent(
    dynamic raw,
  ) {
    final map = _asStringMap(raw);
    if (map == null) {
      return null;
    }
    final journeyId = map['journeyId']?.toString();
    final rawStatus = map['status']?.toString();
    if (journeyId == null || journeyId.isEmpty || rawStatus == null) {
      return null;
    }

    return JourneyStatusChangedRealtimeEvent(
      journeyId: journeyId,
      status: _parseWireJourneyStatus(rawStatus),
      changedAt: _asDateTime(map['changedAt']) ?? DateTime.now().toUtc(),
    );
  }

  static Map<String, Object?>? _asStringMap(dynamic raw) {
    if (raw is! Map<Object?, Object?>) {
      return null;
    }
    return <String, Object?>{
      for (final entry in raw.entries)
        if (entry.key != null) entry.key.toString(): entry.value,
    };
  }

  static int? _asInt(Object? value) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }

  static DateTime? _asDateTime(Object? value) {
    if (value is DateTime) {
      return value.toUtc();
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value)?.toUtc();
    }
    return null;
  }

  static JourneySummaryStatus _parseSummaryStatus(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'PENDING' => JourneySummaryStatus.pending,
      'READY' => JourneySummaryStatus.ready,
      'FAILED' => JourneySummaryStatus.failed,
      _ => JourneySummaryStatus.unknown,
    };
  }

  static JourneyStatus _parseWireJourneyStatus(String raw) {
    return switch (raw.trim().toUpperCase()) {
      'ACTIVE' => JourneyStatus.active,
      'COMPLETED' => JourneyStatus.completed,
      'UNMATCHED' => JourneyStatus.unmatched,
      'BLOCKED' => JourneyStatus.blocked,
      _ => JourneyStatus.unknown,
    };
  }
}
