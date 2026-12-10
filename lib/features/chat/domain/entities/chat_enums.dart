/// Realtime socket connection state exposed to chat domain & presentation.
enum ChatConnectionStatus {
  disconnected,
  connecting,
  connected,
}

/// Local/server delivery state of a chat message.
enum ChatDeliveryStatus {
  sending,
  sent,
  failed,
}

/// Relationship mode shown on a chat partner summary.
enum ChatPartnerRelationshipMode {
  dating,
  friendship,
  both,
  unknown,
}

/// Faith preference shown on a chat partner summary.
enum ChatPartnerFaithPreference {
  withFaith,
  withoutFaith,
  unknown,
}

/// Author role of a chat message.
enum MessageSenderType {
  user,
  aiCompanion,
}

/// Prompt preset types accepted by `POST /api/v1/conversations/:id/ai-prompt`.
enum AiChatPromptType {
  icebreaker('ICEBREAKER'),
  funQuestion('FUN_QUESTION'),
  journeyReflect('JOURNEY_REFLECT'),
  custom('CUSTOM');

  const AiChatPromptType(this.wireName);

  final String wireName;
}
