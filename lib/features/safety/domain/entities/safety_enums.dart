/// Context in which a safety report is submitted (`/api/v1/safety/reports`).
enum ReportContextTypeOption {
  profile('PROFILE'),
  chatMessage('CHAT_MESSAGE'),
  journeyAnswer('JOURNEY_ANSWER'),
  unknown('UNKNOWN');

  const ReportContextTypeOption(this.wireName);

  final String wireName;

  static ReportContextTypeOption fromWireName(String? raw) {
    if (raw == null) {
      return ReportContextTypeOption.unknown;
    }
    final normalized = raw.trim().toUpperCase();
    for (final value in ReportContextTypeOption.values) {
      if (value.wireName == normalized) {
        return value;
      }
    }
    return ReportContextTypeOption.unknown;
  }
}

/// Reason selected by the reporting user (`/api/v1/safety/reports`).
enum ReportReasonOption {
  harassment('HARASSMENT'),
  inappropriateContent('INAPPROPRIATE_CONTENT'),
  underageSuspected('UNDERAGE_SUSPECTED'),
  spamScam('SPAM_SCAM'),
  hateSpeech('HATE_SPEECH'),
  other('OTHER'),
  unknown('UNKNOWN');

  const ReportReasonOption(this.wireName);

  final String wireName;
}

/// Moderation lifecycle status returned after creating a report.
enum ReportStatusValue {
  open('OPEN'),
  inReview('IN_REVIEW'),
  resolved('RESOLVED'),
  dismissed('DISMISSED'),
  unknown('UNKNOWN');

  const ReportStatusValue(this.wireName);

  final String wireName;
}
