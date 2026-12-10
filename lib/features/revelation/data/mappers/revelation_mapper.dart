import 'package:oanyeh_api/oanyeh_api.dart' as api;

import '../../domain/entities/revelation_entities.dart';
import '../../domain/entities/revelation_enums.dart';
import '../../domain/entities/revelation_realtime_event.dart';

/// Maps OpenAPI `oanyeh_api` revelation/summary DTOs and WebSocket payloads into
/// pure domain entities (R1, R5, D3).
abstract final class RevelationMapper {
  static RevelationQuestionCategory mapCategory(api.QuestionCategory category) {
    return switch (category) {
      api.QuestionCategory.DAILY_LIFE => RevelationQuestionCategory.dailyLife,
      api.QuestionCategory.VALUES => RevelationQuestionCategory.coreValues,
      api.QuestionCategory.COMMUNICATION =>
        RevelationQuestionCategory.communication,
      api.QuestionCategory.RELATIONSHIP_VISION =>
        RevelationQuestionCategory.relationshipVision,
      api.QuestionCategory.FAITH_AND_MEANING =>
        RevelationQuestionCategory.faithAndMeaning,
      api.QuestionCategory.FUTURE_PLANS =>
        RevelationQuestionCategory.futurePlans,
      api.QuestionCategory.unknownDefaultOpenApi =>
        RevelationQuestionCategory.unknown,
    };
  }

  static RevelationSummaryStatus mapSummaryStatus(api.SummaryStatus status) {
    return switch (status) {
      api.SummaryStatus.PENDING => RevelationSummaryStatus.pending,
      api.SummaryStatus.READY => RevelationSummaryStatus.ready,
      api.SummaryStatus.FAILED => RevelationSummaryStatus.failed,
      api.SummaryStatus.unknownDefaultOpenApi =>
        RevelationSummaryStatus.unknown,
    };
  }

  static RevelationSummarySource mapSummarySource(api.SummarySource source) {
    return switch (source) {
      api.SummarySource.AI_EXTERNAL => RevelationSummarySource.aiExternal,
      api.SummarySource.HEURISTIC_FALLBACK =>
        RevelationSummarySource.heuristicFallback,
      api.SummarySource.unknownDefaultOpenApi =>
        RevelationSummarySource.unknown,
    };
  }

  static RevelationJourneyStatus mapJourneyStatus(api.JourneyStatus status) {
    return switch (status) {
      api.JourneyStatus.ACTIVE => RevelationJourneyStatus.active,
      api.JourneyStatus.COMPLETED => RevelationJourneyStatus.completed,
      api.JourneyStatus.UNMATCHED => RevelationJourneyStatus.unmatched,
      api.JourneyStatus.BLOCKED => RevelationJourneyStatus.blocked,
      api.JourneyStatus.unknownDefaultOpenApi =>
        RevelationJourneyStatus.unknown,
    };
  }

  static RevealedAnswer toRevealedAnswer(api.AnswerPublicView dto) {
    return RevealedAnswer(
      answerId: dto.answerId,
      selectedOptionKey: dto.selectedOptionKey,
      selectedOptionLabel: dto.selectedOptionLabel,
      textResponse: dto.textResponse,
      submittedAt: dto.submittedAt,
    );
  }

  static RevealedQuestionPair toQuestionPair(
    api.RevealedQuestionAnswerPair dto,
  ) {
    return RevealedQuestionPair(
      journeyQuestionId: dto.journeyQuestionId,
      orderIndex: dto.orderIndex,
      category: mapCategory(dto.category),
      promptText: dto.promptText,
      myAnswer: toRevealedAnswer(dto.myAnswer),
      partnerAnswer: toRevealedAnswer(dto.partnerAnswer),
    );
  }

  static TierRevelation toTierRevelation(api.TierRevelationResponse dto) {
    final sortedItems = dto.items.map(toQuestionPair).toList()
      ..sort(
        (RevealedQuestionPair a, RevealedQuestionPair b) =>
            a.orderIndex.compareTo(b.orderIndex),
      );
    return TierRevelation(
      journeyId: dto.journeyId,
      tierNumber: dto.tierNumber,
      totalTiers: dto.totalTiers,
      revealedAt: dto.revealedAt,
      nextTierUnlocked: dto.nextTierUnlocked,
      nextTierNumber: dto.nextTierNumber,
      items: List<RevealedQuestionPair>.unmodifiable(sortedItems),
    );
  }

  static TierSummary toTierSummary(api.TierSummaryResponse dto) {
    return TierSummary(
      journeyId: dto.journeyId,
      tierNumber: dto.tierNumber,
      status: mapSummaryStatus(dto.status),
      source: mapSummarySource(dto.source_),
      headline: dto.headline,
      summaryText: dto.summaryText,
      sharedPoints: List<String>.unmodifiable(dto.sharedPoints),
      topicsToExplore: List<String>.unmodifiable(dto.topicsToExplore),
      suggestedIcebreakers: List<String>.unmodifiable(dto.suggestedIcebreakers),
      convergencePercentage: dto.convergencePercentage,
      generatedAt: dto.generatedAt,
    );
  }

  /// Parses `journey.summary_ready` WebSocket payload (R1: zero answer text).
  static SummaryReadyRealtimeEvent? parseSummaryReadyEvent(dynamic raw) {
    final map = _asStringMap(raw);
    if (map == null) {
      return null;
    }
    final journeyId = map['journeyId']?.toString();
    final tierNumber = _asInt(map['tierNumber']);
    if (journeyId == null || journeyId.isEmpty || tierNumber == null) {
      return null;
    }

    return SummaryReadyRealtimeEvent(
      journeyId: journeyId,
      tierNumber: tierNumber,
      summaryStatus: _parseWireSummaryStatus(map['summaryStatus']?.toString()),
      readyAt: _asDateTime(map['readyAt']) ?? DateTime.now().toUtc(),
    );
  }

  /// Parses `journey.status_changed` WebSocket payload.
  static RevelationStatusChangedRealtimeEvent? parseStatusChangedEvent(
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

    return RevelationStatusChangedRealtimeEvent(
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

  static TierRevelation tierRevelationFromJson(Map<String, Object?> json) {
    final rawItems = (json['items'] as List<Object?>?) ?? const <Object?>[];
    final parsedItems = rawItems
        .map(_asStringMap)
        .whereType<Map<String, Object?>>()
        .map(_questionPairFromMap)
        .toList()
      ..sort(
        (RevealedQuestionPair a, RevealedQuestionPair b) =>
            a.orderIndex.compareTo(b.orderIndex),
      );
    return TierRevelation(
      journeyId: json['journeyId']?.toString() ?? '',
      tierNumber: _asInt(json['tierNumber']) ?? 1,
      totalTiers: _asInt(json['totalTiers']) ?? 30,
      revealedAt: _asDateTime(json['revealedAt']) ?? DateTime.now().toUtc(),
      nextTierUnlocked: (json['nextTierUnlocked'] as bool?) ?? false,
      nextTierNumber: _asInt(json['nextTierNumber']),
      items: List<RevealedQuestionPair>.unmodifiable(parsedItems),
    );
  }

  static RevealedQuestionPair _questionPairFromMap(Map<String, Object?> map) {
    return RevealedQuestionPair(
      journeyQuestionId: map['journeyQuestionId']?.toString() ?? '',
      orderIndex: _asInt(map['orderIndex']) ?? 1,
      category: _parseWireCategory(map['category']?.toString()),
      promptText: map['promptText']?.toString() ?? '',
      myAnswer: _revealedAnswerFromMap(_asStringMap(map['myAnswer'])),
      partnerAnswer: _revealedAnswerFromMap(_asStringMap(map['partnerAnswer'])),
    );
  }

  static RevealedAnswer _revealedAnswerFromMap(Map<String, Object?>? map) {
    return RevealedAnswer(
      answerId: map?['answerId']?.toString() ?? '',
      selectedOptionKey: map?['selectedOptionKey']?.toString(),
      selectedOptionLabel: map?['selectedOptionLabel']?.toString(),
      textResponse: map?['textResponse']?.toString(),
      submittedAt: _asDateTime(map?['submittedAt']) ?? DateTime.now().toUtc(),
    );
  }

  static RevelationQuestionCategory _parseWireCategory(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'DAILY_LIFE' => RevelationQuestionCategory.dailyLife,
      'VALUES' => RevelationQuestionCategory.coreValues,
      'COMMUNICATION' => RevelationQuestionCategory.communication,
      'RELATIONSHIP_VISION' => RevelationQuestionCategory.relationshipVision,
      'FAITH_AND_MEANING' => RevelationQuestionCategory.faithAndMeaning,
      'FUTURE_PLANS' => RevelationQuestionCategory.futurePlans,
      'HUMOR_AND_FUN' => RevelationQuestionCategory.humorAndFun,
      'SCENARIOS_AND_DILEMMAS' =>
        RevelationQuestionCategory.scenariosAndDilemmas,
      _ => RevelationQuestionCategory.unknown,
    };
  }

  static RevelationSummaryStatus _parseWireSummaryStatus(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'PENDING' => RevelationSummaryStatus.pending,
      'READY' => RevelationSummaryStatus.ready,
      'FAILED' => RevelationSummaryStatus.failed,
      _ => RevelationSummaryStatus.unknown,
    };
  }

  static RevelationJourneyStatus _parseWireJourneyStatus(String raw) {
    return switch (raw.trim().toUpperCase()) {
      'ACTIVE' => RevelationJourneyStatus.active,
      'COMPLETED' => RevelationJourneyStatus.completed,
      'UNMATCHED' => RevelationJourneyStatus.unmatched,
      'BLOCKED' => RevelationJourneyStatus.blocked,
      _ => RevelationJourneyStatus.unknown,
    };
  }
}
