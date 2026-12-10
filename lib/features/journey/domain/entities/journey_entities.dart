import 'journey_enums.dart';

/// Page-based pagination metadata for journey lists.
class JourneyPagination {
  const JourneyPagination({
    required this.page,
    required this.limit,
    required this.total,
    required this.totalPages,
  });

  final int page;
  final int limit;
  final int total;
  final int totalPages;

  bool get hasNextPage => page < totalPages;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyPagination &&
            other.page == page &&
            other.limit == limit &&
            other.total == total &&
            other.totalPages == totalPages;
  }

  @override
  int get hashCode => Object.hash(page, limit, total, totalPages);
}

/// Minimal authenticated user identity for the duo header avatars.
class JourneyMyIdentity {
  const JourneyMyIdentity({
    required this.displayName,
    this.avatarUrl,
  });

  final String displayName;
  final String? avatarUrl;

  String get initials {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) {
      return '?';
    }
    return trimmed.substring(0, 1).toUpperCase();
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyMyIdentity &&
            other.displayName == displayName &&
            other.avatarUrl == avatarUrl;
  }

  @override
  int get hashCode => Object.hash(displayName, avatarUrl);
}

/// Public summary of the partner inside a duo journey (no sensitive PII).
class JourneyPartnerSummary {
  const JourneyPartnerSummary({
    required this.userId,
    required this.displayName,
    required this.age,
    required this.countryCode,
    required this.faithPreference,
    this.city,
    this.avatarUrl,
  });

  final String userId;
  final String displayName;
  final int age;
  final String? city;
  final String countryCode;
  final String? avatarUrl;
  final JourneyFaithMode faithPreference;

  String get initials {
    final trimmed = displayName.trim();
    if (trimmed.isEmpty) {
      return '?';
    }
    return trimmed.substring(0, 1).toUpperCase();
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyPartnerSummary &&
            other.userId == userId &&
            other.displayName == displayName &&
            other.age == age &&
            other.city == city &&
            other.countryCode == countryCode &&
            other.avatarUrl == avatarUrl &&
            other.faithPreference == faithPreference;
  }

  @override
  int get hashCode => Object.hash(
        userId,
        displayName,
        age,
        city,
        countryCode,
        avatarUrl,
        faithPreference,
      );
}

/// Summary badge for one tier `1..30` along the journey path (R1, R2).
class JourneyTierBadge {
  const JourneyTierBadge({
    required this.tierNumber,
    required this.status,
    required this.questionsCount,
    required this.myAnsweredCount,
    required this.partnerAnsweredCount,
    required this.isRevealed,
    this.chapterNumber,
    this.chapterTitle,
    this.isAiGenerated = false,
    this.unlockedAt,
    this.completedAt,
  });

  final int tierNumber;
  final int? chapterNumber;
  final String? chapterTitle;
  final bool isAiGenerated;
  final TierStatus status;
  final int questionsCount;
  final int myAnsweredCount;
  final int partnerAnsweredCount;
  final bool isRevealed;
  final DateTime? unlockedAt;
  final DateTime? completedAt;

  JourneyTierBadge copyWith({
    int? tierNumber,
    int? chapterNumber,
    String? chapterTitle,
    bool? isAiGenerated,
    TierStatus? status,
    int? questionsCount,
    int? myAnsweredCount,
    int? partnerAnsweredCount,
    bool? isRevealed,
    DateTime? unlockedAt,
    DateTime? completedAt,
  }) {
    return JourneyTierBadge(
      tierNumber: tierNumber ?? this.tierNumber,
      chapterNumber: chapterNumber ?? this.chapterNumber,
      chapterTitle: chapterTitle ?? this.chapterTitle,
      isAiGenerated: isAiGenerated ?? this.isAiGenerated,
      status: status ?? this.status,
      questionsCount: questionsCount ?? this.questionsCount,
      myAnsweredCount: myAnsweredCount ?? this.myAnsweredCount,
      partnerAnsweredCount: partnerAnsweredCount ?? this.partnerAnsweredCount,
      isRevealed: isRevealed ?? this.isRevealed,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyTierBadge &&
            other.tierNumber == tierNumber &&
            other.chapterNumber == chapterNumber &&
            other.chapterTitle == chapterTitle &&
            other.isAiGenerated == isAiGenerated &&
            other.status == status &&
            other.questionsCount == questionsCount &&
            other.myAnsweredCount == myAnsweredCount &&
            other.partnerAnsweredCount == partnerAnsweredCount &&
            other.isRevealed == isRevealed &&
            other.unlockedAt == unlockedAt &&
            other.completedAt == completedAt;
  }

  @override
  int get hashCode => Object.hash(
        tierNumber,
        chapterNumber,
        chapterTitle,
        isAiGenerated,
        status,
        questionsCount,
        myAnsweredCount,
        partnerAnsweredCount,
        isRevealed,
        unlockedAt,
        completedAt,
      );
}

/// Overview item from `GET /api/v1/journeys`.
class JourneyListItem {
  const JourneyListItem({
    required this.journeyId,
    required this.matchId,
    required this.mode,
    required this.faithMode,
    required this.status,
    required this.currentTierNumber,
    required this.totalTiers,
    required this.partner,
    required this.startedAt,
    this.completedAt,
  });

  final String journeyId;
  final String matchId;
  final JourneyMode mode;
  final JourneyFaithMode faithMode;
  final JourneyStatus status;
  final int currentTierNumber;
  final int totalTiers;
  final JourneyPartnerSummary partner;
  final DateTime startedAt;
  final DateTime? completedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyListItem &&
            other.journeyId == journeyId &&
            other.matchId == matchId &&
            other.mode == mode &&
            other.faithMode == faithMode &&
            other.status == status &&
            other.currentTierNumber == currentTierNumber &&
            other.totalTiers == totalTiers &&
            other.partner == partner &&
            other.startedAt == startedAt &&
            other.completedAt == completedAt;
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        matchId,
        mode,
        faithMode,
        status,
        currentTierNumber,
        totalTiers,
        partner,
        startedAt,
        completedAt,
      );
}

/// Paginated list of duo journeys.
class JourneyListPage {
  const JourneyListPage({
    required this.items,
    required this.pagination,
  });

  final List<JourneyListItem> items;
  final JourneyPagination pagination;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyListPage &&
            _listEquals(other.items, items) &&
            other.pagination == pagination;
  }

  @override
  int get hashCode => Object.hash(Object.hashAll(items), pagination);
}

/// Full duo journey overview including the 30 tier badges & daily limit metadata (R1, R2, R3).
class JourneyDetail {
  const JourneyDetail({
    required this.journeyId,
    required this.matchId,
    required this.mode,
    required this.faithMode,
    required this.status,
    required this.currentTierNumber,
    required this.totalTiers,
    required this.partner,
    required this.tiers,
    required this.startedAt,
    this.completedAt,
    this.dailyTiersCompletedCount = 0,
    this.dailyTierLimit = 2,
    this.dailyLimitReached = false,
    this.nextTierAvailableAt,
  });

  final String journeyId;
  final String matchId;
  final JourneyMode mode;
  final JourneyFaithMode faithMode;
  final JourneyStatus status;
  final int currentTierNumber;
  final int totalTiers;
  final JourneyPartnerSummary partner;
  final List<JourneyTierBadge> tiers;
  final DateTime startedAt;
  final DateTime? completedAt;
  final int dailyTiersCompletedCount;
  final int dailyTierLimit;
  final bool dailyLimitReached;
  final DateTime? nextTierAvailableAt;

  JourneyDetail copyWith({
    JourneyStatus? status,
    int? currentTierNumber,
    List<JourneyTierBadge>? tiers,
    DateTime? completedAt,
    int? dailyTiersCompletedCount,
    int? dailyTierLimit,
    bool? dailyLimitReached,
    DateTime? nextTierAvailableAt,
    bool clearNextTierAvailableAt = false,
  }) {
    return JourneyDetail(
      journeyId: journeyId,
      matchId: matchId,
      mode: mode,
      faithMode: faithMode,
      status: status ?? this.status,
      currentTierNumber: currentTierNumber ?? this.currentTierNumber,
      totalTiers: totalTiers,
      partner: partner,
      tiers: tiers ?? this.tiers,
      startedAt: startedAt,
      completedAt: completedAt ?? this.completedAt,
      dailyTiersCompletedCount:
          dailyTiersCompletedCount ?? this.dailyTiersCompletedCount,
      dailyTierLimit: dailyTierLimit ?? this.dailyTierLimit,
      dailyLimitReached: dailyLimitReached ?? this.dailyLimitReached,
      nextTierAvailableAt: clearNextTierAvailableAt
          ? null
          : (nextTierAvailableAt ?? this.nextTierAvailableAt),
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is JourneyDetail &&
            other.journeyId == journeyId &&
            other.matchId == matchId &&
            other.mode == mode &&
            other.faithMode == faithMode &&
            other.status == status &&
            other.currentTierNumber == currentTierNumber &&
            other.totalTiers == totalTiers &&
            other.partner == partner &&
            _listEquals(other.tiers, tiers) &&
            other.startedAt == startedAt &&
            other.completedAt == completedAt &&
            other.dailyTiersCompletedCount == dailyTiersCompletedCount &&
            other.dailyTierLimit == dailyTierLimit &&
            other.dailyLimitReached == dailyLimitReached &&
            other.nextTierAvailableAt == nextTierAvailableAt;
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        matchId,
        mode,
        faithMode,
        status,
        currentTierNumber,
        totalTiers,
        partner,
        Object.hashAll(tiers),
        startedAt,
        completedAt,
        dailyTiersCompletedCount,
        dailyTierLimit,
        dailyLimitReached,
        nextTierAvailableAt,
      );
}

/// Selectable answer option for a choice question.
class QuestionOption {
  const QuestionOption({
    required this.optionKey,
    required this.label,
    required this.orderIndex,
  });

  final String optionKey;
  final String label;
  final int orderIndex;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is QuestionOption &&
            other.optionKey == optionKey &&
            other.label == label &&
            other.orderIndex == orderIndex;
  }

  @override
  int get hashCode => Object.hash(optionKey, label, orderIndex);
}

/// Caller's own submitted answer (R1: partner answer never exists here).
class MyQuestionAnswer {
  const MyQuestionAnswer({
    required this.answerId,
    required this.submittedAt,
    this.selectedOptionKey,
    this.selectedOptionLabel,
    this.textResponse,
  });

  final String answerId;
  final String? selectedOptionKey;
  final String? selectedOptionLabel;
  final String? textResponse;
  final DateTime submittedAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MyQuestionAnswer &&
            other.answerId == answerId &&
            other.selectedOptionKey == selectedOptionKey &&
            other.selectedOptionLabel == selectedOptionLabel &&
            other.textResponse == textResponse &&
            other.submittedAt == submittedAt;
  }

  @override
  int get hashCode => Object.hash(
        answerId,
        selectedOptionKey,
        selectedOptionLabel,
        textResponse,
        submittedAt,
      );
}

/// Question inside an unlocked tier (R1: exposes only `myAnswer` and
/// boolean `partnerHasAnswered`, never the partner's answer content).
class TierQuestion {
  const TierQuestion({
    required this.journeyQuestionId,
    required this.orderIndex,
    required this.category,
    required this.questionType,
    required this.promptText,
    required this.options,
    required this.partnerHasAnswered,
    this.isAiGenerated = false,
    this.helperText,
    this.myAnswer,
  });

  final String journeyQuestionId;
  final int orderIndex;
  final QuestionCategory category;
  final JourneyQuestionType questionType;
  final String promptText;
  final String? helperText;
  final List<QuestionOption> options;
  final MyQuestionAnswer? myAnswer;
  final bool partnerHasAnswered;
  final bool isAiGenerated;

  bool get isAnsweredByMe => myAnswer != null;

  TierQuestion copyWith({
    MyQuestionAnswer? myAnswer,
    bool? partnerHasAnswered,
    bool? isAiGenerated,
  }) {
    return TierQuestion(
      journeyQuestionId: journeyQuestionId,
      orderIndex: orderIndex,
      category: category,
      questionType: questionType,
      promptText: promptText,
      helperText: helperText,
      options: options,
      myAnswer: myAnswer ?? this.myAnswer,
      partnerHasAnswered: partnerHasAnswered ?? this.partnerHasAnswered,
      isAiGenerated: isAiGenerated ?? this.isAiGenerated,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TierQuestion &&
            other.journeyQuestionId == journeyQuestionId &&
            other.orderIndex == orderIndex &&
            other.category == category &&
            other.questionType == questionType &&
            other.promptText == promptText &&
            other.helperText == helperText &&
            _listEquals(other.options, options) &&
            other.myAnswer == myAnswer &&
            other.partnerHasAnswered == partnerHasAnswered &&
            other.isAiGenerated == isAiGenerated;
  }

  @override
  int get hashCode => Object.hash(
        journeyQuestionId,
        orderIndex,
        category,
        questionType,
        promptText,
        helperText,
        Object.hashAll(options),
        myAnswer,
        partnerHasAnswered,
        isAiGenerated,
      );
}

/// Detailed view of a single unlocked tier and its questions (R1, R2).
class TierDetail {
  const TierDetail({
    required this.journeyId,
    required this.tierNumber,
    required this.totalTiers,
    required this.status,
    required this.isRevealed,
    required this.myAnsweredCount,
    required this.partnerAnsweredCount,
    required this.totalQuestions,
    required this.summaryAvailable,
    required this.questions,
    this.chapterNumber,
    this.chapterTitle,
    this.isAiGenerated = false,
  });

  final String journeyId;
  final int tierNumber;
  final int? chapterNumber;
  final String? chapterTitle;
  final bool isAiGenerated;
  final int totalTiers;
  final TierStatus status;
  final bool isRevealed;
  final int myAnsweredCount;
  final int partnerAnsweredCount;
  final int totalQuestions;
  final bool summaryAvailable;
  final List<TierQuestion> questions;

  TierDetail copyWith({
    int? chapterNumber,
    String? chapterTitle,
    bool? isAiGenerated,
    TierStatus? status,
    bool? isRevealed,
    int? myAnsweredCount,
    int? partnerAnsweredCount,
    int? totalQuestions,
    bool? summaryAvailable,
    List<TierQuestion>? questions,
  }) {
    return TierDetail(
      journeyId: journeyId,
      tierNumber: tierNumber,
      chapterNumber: chapterNumber ?? this.chapterNumber,
      chapterTitle: chapterTitle ?? this.chapterTitle,
      isAiGenerated: isAiGenerated ?? this.isAiGenerated,
      totalTiers: totalTiers,
      status: status ?? this.status,
      isRevealed: isRevealed ?? this.isRevealed,
      myAnsweredCount: myAnsweredCount ?? this.myAnsweredCount,
      partnerAnsweredCount: partnerAnsweredCount ?? this.partnerAnsweredCount,
      totalQuestions: totalQuestions ?? this.totalQuestions,
      summaryAvailable: summaryAvailable ?? this.summaryAvailable,
      questions: questions ?? this.questions,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TierDetail &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.chapterNumber == chapterNumber &&
            other.chapterTitle == chapterTitle &&
            other.isAiGenerated == isAiGenerated &&
            other.totalTiers == totalTiers &&
            other.status == status &&
            other.isRevealed == isRevealed &&
            other.myAnsweredCount == myAnsweredCount &&
            other.partnerAnsweredCount == partnerAnsweredCount &&
            other.totalQuestions == totalQuestions &&
            other.summaryAvailable == summaryAvailable &&
            _listEquals(other.questions, questions);
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        tierNumber,
        chapterNumber,
        chapterTitle,
        isAiGenerated,
        totalTiers,
        status,
        isRevealed,
        myAnsweredCount,
        partnerAnsweredCount,
        totalQuestions,
        summaryAvailable,
        Object.hashAll(questions),
      );
}

/// Payload for submitting an answer to a single question.
class SubmitAnswerInput {
  const SubmitAnswerInput({
    required this.journeyId,
    required this.tierNumber,
    required this.journeyQuestionId,
    this.selectedOptionKey,
    this.textResponse,
  });

  final String journeyId;
  final int tierNumber;
  final String journeyQuestionId;
  final String? selectedOptionKey;
  final String? textResponse;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SubmitAnswerInput &&
            other.journeyId == journeyId &&
            other.tierNumber == tierNumber &&
            other.journeyQuestionId == journeyQuestionId &&
            other.selectedOptionKey == selectedOptionKey &&
            other.textResponse == textResponse;
  }

  @override
  int get hashCode => Object.hash(
        journeyId,
        tierNumber,
        journeyQuestionId,
        selectedOptionKey,
        textResponse,
      );
}

/// Response returned after submitting an answer (R1: zero partner answer data).
class SubmitAnswerOutcome {
  const SubmitAnswerOutcome({
    required this.myAnswer,
    required this.tierNumber,
    required this.tierStatus,
    required this.myAnsweredCount,
    required this.totalQuestions,
    required this.justRevealed,
    required this.nextTierUnlocked,
    this.unlockedTierNumber,
    this.nextTierAvailableAt,
  });

  final MyQuestionAnswer myAnswer;
  final int tierNumber;
  final TierStatus tierStatus;
  final int myAnsweredCount;
  final int totalQuestions;
  final bool justRevealed;
  final bool nextTierUnlocked;
  final int? unlockedTierNumber;
  final DateTime? nextTierAvailableAt;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SubmitAnswerOutcome &&
            other.myAnswer == myAnswer &&
            other.tierNumber == tierNumber &&
            other.tierStatus == tierStatus &&
            other.myAnsweredCount == myAnsweredCount &&
            other.totalQuestions == totalQuestions &&
            other.justRevealed == justRevealed &&
            other.nextTierUnlocked == nextTierUnlocked &&
            other.unlockedTierNumber == unlockedTierNumber &&
            other.nextTierAvailableAt == nextTierAvailableAt;
  }

  @override
  int get hashCode => Object.hash(
        myAnswer,
        tierNumber,
        tierStatus,
        myAnsweredCount,
        totalQuestions,
        justRevealed,
        nextTierUnlocked,
        unlockedTierNumber,
        nextTierAvailableAt,
      );
}

bool _listEquals<T>(List<T> a, List<T> b) {
  if (identical(a, b)) {
    return true;
  }
  if (a.length != b.length) {
    return false;
  }
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) {
      return false;
    }
  }
  return true;
}
