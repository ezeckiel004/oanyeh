import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_failure.freezed.dart';

/// Standard machine error codes aligned with `ApiErrorResponse.errorCode`.
enum ApiErrorCode {
  validationError('VALIDATION_ERROR'),
  unauthorized('UNAUTHORIZED'),
  tokenExpired('TOKEN_EXPIRED'),
  refreshTokenReused('REFRESH_TOKEN_REUSED'),
  forbidden('FORBIDDEN'),
  underageNotAllowed('UNDERAGE_NOT_ALLOWED'),
  consentRequired('CONSENT_REQUIRED'),
  tierLocked('TIER_LOCKED'),
  tierNotRevealed('TIER_NOT_REVEALED'),
  tierAlreadyCompleted('TIER_ALREADY_COMPLETED'),
  userBlocked('USER_BLOCKED'),
  accountSuspended('ACCOUNT_SUSPENDED'),
  notFound('NOT_FOUND'),
  conflict('CONFLICT'),
  alreadyAnswered('ALREADY_ANSWERED'),
  alreadyMatched('ALREADY_MATCHED'),
  emailAlreadyExists('EMAIL_ALREADY_EXISTS'),
  rateLimitExceeded('RATE_LIMIT_EXCEEDED'),
  dailySuggestionLimitReached('DAILY_SUGGESTION_LIMIT_REACHED'),
  dailyTierLimitReached('DAILY_TIER_LIMIT_REACHED'),
  aiCompanionUnavailable('AI_COMPANION_UNAVAILABLE'),
  internalError('INTERNAL_ERROR');

  const ApiErrorCode(this.wireName);

  final String wireName;

  static ApiErrorCode fromWireName(String? rawCode, {int? statusCode}) {
    if (rawCode != null) {
      final normalized = rawCode.trim().toUpperCase();
      for (final value in ApiErrorCode.values) {
        if (value.wireName == normalized) {
          return value;
        }
      }
    }

    return switch (statusCode) {
      400 || 422 => ApiErrorCode.validationError,
      401 => ApiErrorCode.unauthorized,
      403 => ApiErrorCode.forbidden,
      404 => ApiErrorCode.notFound,
      409 => ApiErrorCode.conflict,
      429 => ApiErrorCode.rateLimitExceeded,
      _ => ApiErrorCode.internalError,
    };
  }
}

/// Typed domain/application failure free of transport or UI dependencies.
@Freezed(makeCollectionsUnmodifiable: false)
sealed class AppFailure with _$AppFailure implements Exception {
  const factory AppFailure.api({
    required ApiErrorCode code,
    required String rawCode,
    required int statusCode,
    String? serverMessage,
    String? requestId,
    @Default(<String, Object?>{}) Map<String, Object?> details,
  }) = ApiFailure;

  const factory AppFailure.network({String? detail}) = NetworkFailure;

  const factory AppFailure.timeout() = TimeoutFailure;

  const factory AppFailure.cancelled() = CancelledFailure;

  const factory AppFailure.unexpected({String? detail}) = UnexpectedFailure;
}
