import 'partner_profile_summary.dart';

/// Page-based pagination metadata for bounded discovery and match lists.
class DiscoveryPagination {
  const DiscoveryPagination({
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
        other is DiscoveryPagination &&
            other.page == page &&
            other.limit == limit &&
            other.total == total &&
            other.totalPages == totalPages;
  }

  @override
  int get hashCode => Object.hash(page, limit, total, totalPages);
}

/// Single daily suggestion item returned by `/api/v1/matching/suggestions`.
class DailySuggestion {
  const DailySuggestion({
    required this.suggestionId,
    required this.rank,
    required this.reasonTags,
    required this.decided,
    required this.profile,
    this.hasIncomingInterest = false,
  });

  final String suggestionId;
  final int rank;
  final List<String> reasonTags;
  final bool hasIncomingInterest;
  final bool decided;
  final PartnerProfileSummary profile;

  bool get isIncomingInterest =>
      hasIncomingInterest || reasonTags.contains('INCOMING_INTEREST');

  DailySuggestion copyWith({
    String? suggestionId,
    int? rank,
    List<String>? reasonTags,
    bool? hasIncomingInterest,
    bool? decided,
    PartnerProfileSummary? profile,
  }) {
    return DailySuggestion(
      suggestionId: suggestionId ?? this.suggestionId,
      rank: rank ?? this.rank,
      reasonTags: reasonTags ?? this.reasonTags,
      hasIncomingInterest: hasIncomingInterest ?? this.hasIncomingInterest,
      decided: decided ?? this.decided,
      profile: profile ?? this.profile,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DailySuggestion &&
            other.suggestionId == suggestionId &&
            other.rank == rank &&
            _stringListEquals(other.reasonTags, reasonTags) &&
            other.hasIncomingInterest == hasIncomingInterest &&
            other.decided == decided &&
            other.profile == profile;
  }

  @override
  int get hashCode => Object.hash(
        suggestionId,
        rank,
        Object.hashAll(reasonTags),
        hasIncomingInterest,
        decided,
        profile,
      );
}

/// Daily suggestions batch including UTC quota info and pagination.
class DailySuggestionsPage {
  const DailySuggestionsPage({
    required this.suggestionDateUtc,
    required this.dailyLimit,
    required this.remainingQuota,
    required this.items,
    required this.pagination,
  });

  final DateTime suggestionDateUtc;
  final int dailyLimit;
  final int remainingQuota;
  final List<DailySuggestion> items;
  final DiscoveryPagination pagination;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DailySuggestionsPage &&
            other.suggestionDateUtc == suggestionDateUtc &&
            other.dailyLimit == dailyLimit &&
            other.remainingQuota == remainingQuota &&
            _suggestionListEquals(other.items, items) &&
            other.pagination == pagination;
  }

  @override
  int get hashCode => Object.hash(
        suggestionDateUtc,
        dailyLimit,
        remainingQuota,
        Object.hashAll(items),
        pagination,
      );
}

bool _stringListEquals(List<String> a, List<String> b) {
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

bool _suggestionListEquals(List<DailySuggestion> a, List<DailySuggestion> b) {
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
