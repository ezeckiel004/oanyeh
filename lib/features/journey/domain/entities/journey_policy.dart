import 'journey_entities.dart';
import 'journey_enums.dart';

/// Pure domain validation and navigation rules for duo journeys (R1, R2).
abstract final class JourneyPolicy {
  static const int minTierNumber = 1;
  static const int maxTierNumber = 30;
  static const int tiersPerChapter = 5;
  static const int chaptersCount = 6;
  static const int defaultDailyTierLimit = 2;
  static const int defaultPageSize = 20;
  static const int maxOptionKeyLength = 64;
  static const int maxTextResponseLength = 600;

  static int chapterForTier(int tierNumber) {
    final safe = tierNumber.clamp(minTierNumber, maxTierNumber);
    return ((safe - 1) ~/ tiersPerChapter) + 1;
  }

  /// Returns `true` when the note/text input field should be visible for [type].
  static bool shouldShowNoteField(JourneyQuestionType type) {
    return type == JourneyQuestionType.choiceWithNote ||
        type == JourneyQuestionType.openText;
  }

  /// Returns `true` when selecting an option is required for [type].
  static bool requiresOptionSelection(JourneyQuestionType type) {
    return type == JourneyQuestionType.singleChoice ||
        type == JourneyQuestionType.choiceWithNote;
  }

  /// Returns `true` when a free-text response is mandatory for [type].
  static bool requiresTextResponse(JourneyQuestionType type) {
    return type == JourneyQuestionType.openText;
  }

  /// Checks whether the user can submit an answer for [question].
  static bool canSubmitAnswer({
    required TierQuestion question,
    String? selectedOptionKey,
    String? textResponse,
  }) {
    if (question.isAnsweredByMe) {
      return false;
    }

    final trimmedText = textResponse?.trim() ?? '';
    if (trimmedText.length > maxTextResponseLength) {
      return false;
    }

    switch (question.questionType) {
      case JourneyQuestionType.singleChoice:
      case JourneyQuestionType.choiceWithNote:
        final key = selectedOptionKey?.trim() ?? '';
        return key.isNotEmpty && key.length <= maxOptionKeyLength;
      case JourneyQuestionType.openText:
        return trimmedText.isNotEmpty;
      case JourneyQuestionType.unknown:
        return false;
    }
  }

  /// Builds a normalized [SubmitAnswerInput] respecting `questionType` constraints.
  static SubmitAnswerInput buildSubmitInput({
    required String journeyId,
    required int tierNumber,
    required TierQuestion question,
    String? selectedOptionKey,
    String? textResponse,
  }) {
    final trimmedOption = selectedOptionKey?.trim();
    final trimmedText = textResponse?.trim();
    final normalizedOption = requiresOptionSelection(question.questionType) &&
            trimmedOption != null &&
            trimmedOption.isNotEmpty
        ? trimmedOption
        : null;
    final normalizedText = shouldShowNoteField(question.questionType) &&
            trimmedText != null &&
            trimmedText.isNotEmpty
        ? trimmedText
        : null;

    return SubmitAnswerInput(
      journeyId: journeyId,
      tierNumber: tierNumber,
      journeyQuestionId: question.journeyQuestionId,
      selectedOptionKey: normalizedOption,
      textResponse: normalizedText,
    );
  }

  /// Finds the first unanswered question index, or `0` if all are answered or empty.
  static int firstUnansweredQuestionIndex(List<TierQuestion> questions) {
    for (var i = 0; i < questions.length; i++) {
      if (!questions[i].isAnsweredByMe) {
        return i;
      }
    }
    return 0;
  }

  /// Returns the normalized tier badges sorted `1..totalTiers`.
  static List<JourneyTierBadge> sortedTiers(List<JourneyTierBadge> tiers) {
    final copy = List<JourneyTierBadge>.from(tiers)
      ..sort(
        (JourneyTierBadge a, JourneyTierBadge b) =>
            a.tierNumber.compareTo(b.tierNumber),
      );
    return List<JourneyTierBadge>.unmodifiable(copy);
  }

  /// Clamps a tier number into `1..totalTiers`.
  static int clampTierNumber(int tierNumber, {int totalTiers = maxTierNumber}) {
    final upper = totalTiers < minTierNumber ? minTierNumber : totalTiers;
    return tierNumber.clamp(minTierNumber, upper);
  }
}
