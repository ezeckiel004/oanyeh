import '../../l10n/app_localizations.dart';
import 'app_failure.dart';

/// Maps an [AppFailure] to a localized French user-facing message via [AppLocalizations].
extension AppFailureLocalizationX on AppFailure {
  String toLocalizedMessage(AppLocalizations l10n) {
    return when(
      api: (code, _, _, _, _, _) => switch (code) {
        ApiErrorCode.validationError => l10n.errorValidation,
        ApiErrorCode.unauthorized ||
        ApiErrorCode.tokenExpired ||
        ApiErrorCode.refreshTokenReused =>
          l10n.errorUnauthorized,
        ApiErrorCode.forbidden => l10n.errorForbidden,
        ApiErrorCode.underageNotAllowed => l10n.errorUnderage,
        ApiErrorCode.consentRequired => l10n.errorConsentRequired,
        ApiErrorCode.tierLocked => l10n.errorTierLocked,
        ApiErrorCode.tierNotRevealed => l10n.errorTierNotRevealed,
        ApiErrorCode.tierAlreadyCompleted => l10n.errorConflict,
        ApiErrorCode.userBlocked => l10n.errorUserBlocked,
        ApiErrorCode.accountSuspended => l10n.errorAccountSuspended,
        ApiErrorCode.notFound => l10n.errorNotFound,
        ApiErrorCode.conflict => l10n.errorConflict,
        ApiErrorCode.alreadyAnswered => l10n.errorAlreadyAnswered,
        ApiErrorCode.alreadyMatched => l10n.errorAlreadyMatched,
        ApiErrorCode.emailAlreadyExists => l10n.errorEmailAlreadyExists,
        ApiErrorCode.rateLimitExceeded => l10n.errorRateLimit,
        ApiErrorCode.dailySuggestionLimitReached =>
          l10n.errorDailySuggestionLimit,
        ApiErrorCode.dailyTierLimitReached => l10n.errorDailyTierLimit,
        ApiErrorCode.aiCompanionUnavailable => l10n.errorAiCompanionUnavailable,
        ApiErrorCode.internalError => l10n.errorInternal,
      },
      network: (_) => l10n.errorNetwork,
      timeout: () => l10n.errorTimeout,
      cancelled: () => l10n.errorInternal,
      unexpected: (_) => l10n.errorInternal,
    );
  }
}
