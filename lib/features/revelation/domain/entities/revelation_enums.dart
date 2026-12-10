/// Thematic category of a revealed question.
enum RevelationQuestionCategory {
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

/// Generation lifecycle status of a tier summary.
enum RevelationSummaryStatus {
  pending,
  ready,
  failed,
  unknown,
}

/// Generation source of a tier summary (AI adapter vs local heuristic).
enum RevelationSummarySource {
  aiExternal,
  heuristicFallback,
  unknown,
}

/// Lifecycle status of the parent duo journey.
enum RevelationJourneyStatus {
  active,
  completed,
  unmatched,
  blocked,
  unknown,
}
