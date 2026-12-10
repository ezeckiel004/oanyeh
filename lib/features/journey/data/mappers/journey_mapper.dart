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

  static Map<String, Object?> submitAnswerPayloadFromInput(
    SubmitAnswerInput input,
  ) {
    return <String, Object?>{
      if (input.selectedOptionKey != null)
        'selectedOptionKey': input.selectedOptionKey,
      if (input.textResponse != null) 'textResponse': input.textResponse,
    };
  }

  static JourneyListPage journeyListPageFromJson(Map<String, Object?> json) {
    final rawItems = (json['items'] as List<Object?>?) ?? const <Object?>[];
    final paginationMap =
        _asStringMap(json['pagination']) ?? const <String, Object?>{};
    return JourneyListPage(
      items: rawItems
          .map(_asStringMap)
          .whereType<Map<String, Object?>>()
          .map(_journeyListItemFromMap)
          .toList(growable: false),
      pagination: JourneyPagination(
        page: _asInt(paginationMap['page']) ?? 1,
        limit: _asInt(paginationMap['limit']) ?? 20,
        total: _asInt(paginationMap['total']) ?? 0,
        totalPages: _asInt(paginationMap['totalPages']) ?? 1,
      ),
    );
  }

  static JourneyListItem _journeyListItemFromMap(Map<String, Object?> map) {
    return JourneyListItem(
      journeyId: map['journeyId']?.toString() ?? '',
      matchId: map['matchId']?.toString() ?? '',
      mode: _parseWireMode(map['mode']?.toString()),
      faithMode: _parseWireFaithMode(map['faithMode']?.toString()),
      status: _parseWireJourneyStatus(map['status']?.toString() ?? ''),
      currentTierNumber: _asInt(map['currentTierNumber']) ?? 1,
      totalTiers: _asInt(map['totalTiers']) ?? 30,
      partner: _partnerFromMap(_asStringMap(map['partner'])),
      startedAt: _asDateTime(map['startedAt']) ?? DateTime.now().toUtc(),
      completedAt: _asDateTime(map['completedAt']),
    );
  }

  static JourneyDetail journeyDetailFromJson(Map<String, Object?> json) {
    final rawTiers = (json['tiers'] as List<Object?>?) ?? const <Object?>[];
    return JourneyDetail(
      journeyId: json['journeyId']?.toString() ?? '',
      matchId: json['matchId']?.toString() ?? '',
      mode: _parseWireMode(json['mode']?.toString()),
      faithMode: _parseWireFaithMode(json['faithMode']?.toString()),
      status: _parseWireJourneyStatus(json['status']?.toString() ?? ''),
      currentTierNumber: _asInt(json['currentTierNumber']) ?? 1,
      totalTiers: _asInt(json['totalTiers']) ?? 30,
      partner: _partnerFromMap(_asStringMap(json['partner'])),
      tiers: rawTiers
          .map(_asStringMap)
          .whereType<Map<String, Object?>>()
          .map(_tierBadgeFromMap)
          .toList(growable: false),
      startedAt: _asDateTime(json['startedAt']) ?? DateTime.now().toUtc(),
      completedAt: _asDateTime(json['completedAt']),
      dailyTiersCompletedCount: _asInt(json['dailyTiersCompletedCount']) ?? 0,
      dailyTierLimit: _asInt(json['dailyTierLimit']) ?? 2,
      dailyLimitReached: (json['dailyLimitReached'] as bool?) ?? false,
      nextTierAvailableAt: _asDateTime(json['nextTierAvailableAt']),
    );
  }

  static TierDetail tierDetailFromJson(Map<String, Object?> json) {
    final rawQuestions =
        (json['questions'] as List<Object?>?) ?? const <Object?>[];
    final parsedQuestions = rawQuestions
        .map(_asStringMap)
        .whereType<Map<String, Object?>>()
        .map(_tierQuestionFromMap)
        .toList()
      ..sort(
        (TierQuestion a, TierQuestion b) =>
            a.orderIndex.compareTo(b.orderIndex),
      );

    return TierDetail(
      journeyId: json['journeyId']?.toString() ?? '',
      tierNumber: _asInt(json['tierNumber']) ?? 1,
      chapterNumber: _asInt(json['chapterNumber']),
      chapterTitle: json['chapterTitle']?.toString(),
      isAiGenerated: (json['isAiGenerated'] as bool?) ?? false,
      totalTiers: _asInt(json['totalTiers']) ?? 30,
      status: _parseWireTierStatus(json['status']?.toString()),
      isRevealed: (json['isRevealed'] as bool?) ?? false,
      myAnsweredCount: _asInt(json['myAnsweredCount']) ?? 0,
      partnerAnsweredCount: _asInt(json['partnerAnsweredCount']) ?? 0,
      totalQuestions: _asInt(json['totalQuestions']) ?? parsedQuestions.length,
      summaryAvailable: (json['summaryAvailable'] as bool?) ?? false,
      questions: List<TierQuestion>.unmodifiable(parsedQuestions),
    );
  }

  static SubmitAnswerOutcome submitAnswerOutcomeFromJson(
    Map<String, Object?> json,
  ) {
    return SubmitAnswerOutcome(
      myAnswer: _myAnswerFromMap(_asStringMap(json['myAnswer'])),
      tierNumber: _asInt(json['tierNumber']) ?? 1,
      tierStatus: _parseWireTierStatus(json['tierStatus']?.toString()),
      myAnsweredCount: _asInt(json['myAnsweredCount']) ?? 0,
      totalQuestions: _asInt(json['totalQuestions']) ?? 0,
      justRevealed: (json['justRevealed'] as bool?) ?? false,
      nextTierUnlocked: (json['nextTierUnlocked'] as bool?) ?? false,
      unlockedTierNumber: _asInt(json['unlockedTierNumber']),
      nextTierAvailableAt: _asDateTime(json['nextTierAvailableAt']),
    );
  }

  static JourneyPartnerSummary _partnerFromMap(Map<String, Object?>? map) {
    return JourneyPartnerSummary(
      userId: map?['userId']?.toString() ?? '',
      displayName: map?['displayName']?.toString() ?? '',
      age: _asInt(map?['age']) ?? 18,
      city: map?['city']?.toString(),
      countryCode: map?['countryCode']?.toString() ?? '',
      avatarUrl: map?['avatarUrl']?.toString(),
      faithPreference:
          _parseWireFaithMode(map?['faithPreference']?.toString()),
    );
  }

  static JourneyTierBadge _tierBadgeFromMap(Map<String, Object?> map) {
    return JourneyTierBadge(
      tierNumber: _asInt(map['tierNumber']) ?? 1,
      chapterNumber: _asInt(map['chapterNumber']),
      chapterTitle: map['chapterTitle']?.toString(),
      isAiGenerated: (map['isAiGenerated'] as bool?) ?? false,
      status: _parseWireTierStatus(map['status']?.toString()),
      questionsCount: _asInt(map['questionsCount']) ?? 0,
      myAnsweredCount: _asInt(map['myAnsweredCount']) ?? 0,
      partnerAnsweredCount: _asInt(map['partnerAnsweredCount']) ?? 0,
      isRevealed: (map['isRevealed'] as bool?) ?? false,
      unlockedAt: _asDateTime(map['unlockedAt']),
      completedAt: _asDateTime(map['completedAt']),
    );
  }

  static TierQuestion _tierQuestionFromMap(Map<String, Object?> map) {
    final rawOptions = (map['options'] as List<Object?>?) ?? const <Object?>[];
    final sortedOptions = rawOptions
        .map(_asStringMap)
        .whereType<Map<String, Object?>>()
        .map(
          (Map<String, Object?> opt) => QuestionOption(
            optionKey: opt['optionKey']?.toString() ?? '',
            label: opt['label']?.toString() ?? '',
            orderIndex: _asInt(opt['orderIndex']) ?? 0,
          ),
        )
        .toList()
      ..sort(
        (QuestionOption a, QuestionOption b) =>
            a.orderIndex.compareTo(b.orderIndex),
      );
    final rawMyAnswer = _asStringMap(map['myAnswer']);
    return TierQuestion(
      journeyQuestionId: map['journeyQuestionId']?.toString() ?? '',
      orderIndex: _asInt(map['orderIndex']) ?? 1,
      category: _parseWireCategory(map['category']?.toString()),
      questionType: _parseWireQuestionType(map['questionType']?.toString()),
      promptText: map['promptText']?.toString() ?? '',
      helperText: map['helperText']?.toString(),
      options: List<QuestionOption>.unmodifiable(sortedOptions),
      myAnswer: rawMyAnswer == null ? null : _myAnswerFromMap(rawMyAnswer),
      partnerHasAnswered: (map['partnerHasAnswered'] as bool?) ?? false,
      isAiGenerated: (map['isAiGenerated'] as bool?) ?? false,
    );
  }

  static MyQuestionAnswer _myAnswerFromMap(Map<String, Object?>? map) {
    return MyQuestionAnswer(
      answerId: map?['answerId']?.toString() ?? '',
      selectedOptionKey: map?['selectedOptionKey']?.toString(),
      selectedOptionLabel: map?['selectedOptionLabel']?.toString(),
      textResponse: map?['textResponse']?.toString(),
      submittedAt: _asDateTime(map?['submittedAt']) ?? DateTime.now().toUtc(),
    );
  }

  static JourneyMode _parseWireMode(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'DATING' => JourneyMode.dating,
      'FRIENDSHIP' => JourneyMode.friendship,
      _ => JourneyMode.unknown,
    };
  }

  static JourneyFaithMode _parseWireFaithMode(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'WITH_FAITH' => JourneyFaithMode.withFaith,
      'WITHOUT_FAITH' => JourneyFaithMode.withoutFaith,
      _ => JourneyFaithMode.unknown,
    };
  }

  static TierStatus _parseWireTierStatus(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'LOCKED' => TierStatus.locked,
      'IN_PROGRESS' => TierStatus.inProgress,
      'COMPLETED' => TierStatus.completed,
      _ => TierStatus.unknown,
    };
  }

  static QuestionCategory _parseWireCategory(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'DAILY_LIFE' => QuestionCategory.dailyLife,
      'VALUES' => QuestionCategory.coreValues,
      'COMMUNICATION' => QuestionCategory.communication,
      'RELATIONSHIP_VISION' => QuestionCategory.relationshipVision,
      'FAITH_AND_MEANING' => QuestionCategory.faithAndMeaning,
      'FUTURE_PLANS' => QuestionCategory.futurePlans,
      'HUMOR_AND_FUN' => QuestionCategory.humorAndFun,
      'SCENARIOS_AND_DILEMMAS' => QuestionCategory.scenariosAndDilemmas,
      _ => QuestionCategory.unknown,
    };
  }

  static JourneyQuestionType _parseWireQuestionType(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'CHOICE_WITH_NOTE' => JourneyQuestionType.choiceWithNote,
      'SINGLE_CHOICE' => JourneyQuestionType.singleChoice,
      'OPEN_TEXT' => JourneyQuestionType.openText,
      _ => JourneyQuestionType.unknown,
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
