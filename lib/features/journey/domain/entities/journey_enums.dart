/// Effective relationship mode of a duo journey.
enum JourneyMode { dating, friendship, unknown }

/// Effective spiritual/faith preference of a duo journey (R3).
enum JourneyFaithMode { withFaith, withoutFaith, unknown }

/// Lifecycle status of a duo journey.
enum JourneyStatus { active, completed, unmatched, blocked, unknown }

/// Progression status of a single tier `1..30` (R2).
enum TierStatus { locked, inProgress, completed, unknown }

/// Thematic category of a journey question.
enum QuestionCategory {
  dailyLife,
  coreValues,
  communication,
  relationshipVision,
  faithAndMeaning,
  futurePlans,
  humorAndFun,
  scenariosAndDilemmas,
  unknown,
}

/// Input format of a journey question.
enum JourneyQuestionType { choiceWithNote, singleChoice, openText, unknown }

/// Status of the async AI/heuristic tier summary.
enum JourneySummaryStatus { pending, ready, failed, unknown }
