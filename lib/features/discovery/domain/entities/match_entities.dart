import 'daily_suggestion.dart';
import 'discovery_enums.dart';
import 'partner_profile_summary.dart';

/// Input payload for `POST /api/v1/matching/decisions`.
class SubmitDecisionInput {
  const SubmitDecisionInput({
    required this.targetUserId,
    required this.decision,
    required this.mode,
    this.fromSearch = false,
  });

  final String targetUserId;
  final DiscoveryDecisionType decision;
  final DiscoveryMatchMode mode;
  final bool fromSearch;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SubmitDecisionInput &&
            other.targetUserId == targetUserId &&
            other.decision == decision &&
            other.mode == mode &&
            other.fromSearch == fromSearch;
  }

  @override
  int get hashCode => Object.hash(targetUserId, decision, mode, fromSearch);
}

/// Outcome returned by `POST /api/v1/matching/decisions`.
class DecisionOutcome {
  const DecisionOutcome({
    required this.decision,
    required this.isMutualMatch,
    this.matchId,
    this.journeyId,
    this.conversationId,
  });

  final DiscoveryDecisionType decision;
  final bool isMutualMatch;
  final String? matchId;
  final String? journeyId;
  final String? conversationId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DecisionOutcome &&
            other.decision == decision &&
            other.isMutualMatch == isMutualMatch &&
            other.matchId == matchId &&
            other.journeyId == journeyId &&
            other.conversationId == conversationId;
  }

  @override
  int get hashCode => Object.hash(
        decision,
        isMutualMatch,
        matchId,
        journeyId,
        conversationId,
      );
}

/// Active or past match item returned by `GET /api/v1/matching/matches`.
class MatchItem {
  const MatchItem({
    required this.matchId,
    required this.effectiveMode,
    required this.status,
    required this.matchedAt,
    required this.partner,
    this.journeyId,
    this.conversationId,
  });

  final String matchId;
  final String? journeyId;
  final String? conversationId;
  final DiscoveryMatchMode effectiveMode;
  final DiscoveryMatchStatus status;
  final DateTime matchedAt;
  final PartnerProfileSummary partner;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MatchItem &&
            other.matchId == matchId &&
            other.journeyId == journeyId &&
            other.conversationId == conversationId &&
            other.effectiveMode == effectiveMode &&
            other.status == status &&
            other.matchedAt == matchedAt &&
            other.partner == partner;
  }

  @override
  int get hashCode => Object.hash(
        matchId,
        journeyId,
        conversationId,
        effectiveMode,
        status,
        matchedAt,
        partner,
      );
}

/// Incoming interest sent by another user waiting for caller's response.
class IncomingInterestItem {
  const IncomingInterestItem({
    required this.fromUserId,
    required this.mode,
    required this.decidedAt,
    required this.profile,
  });

  final String fromUserId;
  final DiscoveryMatchMode mode;
  final DateTime decidedAt;
  final PartnerProfileSummary profile;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is IncomingInterestItem &&
            other.fromUserId == fromUserId &&
            other.mode == mode &&
            other.decidedAt == decidedAt &&
            other.profile == profile;
  }

  @override
  int get hashCode => Object.hash(fromUserId, mode, decidedAt, profile);
}

/// Profile item returned by `GET /api/v1/matching/search`.
class SearchProfileItem {
  const SearchProfileItem({
    required this.profile,
    this.hasIncomingInterest = false,
    this.incomingMode,
    this.alreadyDecided = false,
    this.alreadyMatched = false,
    this.matchId,
    this.journeyId,
    this.conversationId,
  });

  final PartnerProfileSummary profile;
  final bool hasIncomingInterest;
  final DiscoveryMatchMode? incomingMode;
  final bool alreadyDecided;
  final bool alreadyMatched;
  final String? matchId;
  final String? journeyId;
  final String? conversationId;

  SearchProfileItem copyWith({
    PartnerProfileSummary? profile,
    bool? hasIncomingInterest,
    DiscoveryMatchMode? incomingMode,
    bool? alreadyDecided,
    bool? alreadyMatched,
    String? matchId,
    String? journeyId,
    String? conversationId,
  }) {
    return SearchProfileItem(
      profile: profile ?? this.profile,
      hasIncomingInterest: hasIncomingInterest ?? this.hasIncomingInterest,
      incomingMode: incomingMode ?? this.incomingMode,
      alreadyDecided: alreadyDecided ?? this.alreadyDecided,
      alreadyMatched: alreadyMatched ?? this.alreadyMatched,
      matchId: matchId ?? this.matchId,
      journeyId: journeyId ?? this.journeyId,
      conversationId: conversationId ?? this.conversationId,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SearchProfileItem &&
            other.profile == profile &&
            other.hasIncomingInterest == hasIncomingInterest &&
            other.incomingMode == incomingMode &&
            other.alreadyDecided == alreadyDecided &&
            other.alreadyMatched == alreadyMatched &&
            other.matchId == matchId &&
            other.journeyId == journeyId &&
            other.conversationId == conversationId;
  }

  @override
  int get hashCode => Object.hash(
        profile,
        hasIncomingInterest,
        incomingMode,
        alreadyDecided,
        alreadyMatched,
        matchId,
        journeyId,
        conversationId,
      );
}

/// Paginated match list response.
class MatchListPage {
  const MatchListPage({
    required this.items,
    required this.pagination,
  });

  final List<MatchItem> items;
  final DiscoveryPagination pagination;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MatchListPage &&
            _matchListEquals(other.items, items) &&
            other.pagination == pagination;
  }

  @override
  int get hashCode => Object.hash(Object.hashAll(items), pagination);
}

/// Celebration payload surfaced when a mutual match is created.
class MutualMatchCelebration {
  const MutualMatchCelebration({
    required this.partner,
    required this.mode,
    this.matchId,
    this.journeyId,
    this.conversationId,
  });

  final PartnerProfileSummary partner;
  final DiscoveryMatchMode mode;
  final String? matchId;
  final String? journeyId;
  final String? conversationId;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is MutualMatchCelebration &&
            other.partner == partner &&
            other.mode == mode &&
            other.matchId == matchId &&
            other.journeyId == journeyId &&
            other.conversationId == conversationId;
  }

  @override
  int get hashCode => Object.hash(
        partner,
        mode,
        matchId,
        journeyId,
        conversationId,
      );
}

bool _matchListEquals(List<MatchItem> a, List<MatchItem> b) {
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
