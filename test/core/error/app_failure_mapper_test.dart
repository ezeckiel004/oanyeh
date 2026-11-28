import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/error/app_failure_l10n.dart';
import 'package:oanyeh/core/error/app_failure_mapper.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

void main() {
  group('AppFailureMapper', () {
    final requestOptions = RequestOptions(path: '/api/v1/journeys/1/tiers/1');

    test('maps every standard ApiErrorResponse errorCode accurately', () {
      final cases = <String, (int, ApiErrorCode)>{
        'VALIDATION_ERROR': (400, ApiErrorCode.validationError),
        'UNAUTHORIZED': (401, ApiErrorCode.unauthorized),
        'TOKEN_EXPIRED': (401, ApiErrorCode.tokenExpired),
        'REFRESH_TOKEN_REUSED': (401, ApiErrorCode.refreshTokenReused),
        'FORBIDDEN': (403, ApiErrorCode.forbidden),
        'UNDERAGE_NOT_ALLOWED': (403, ApiErrorCode.underageNotAllowed),
        'CONSENT_REQUIRED': (403, ApiErrorCode.consentRequired),
        'TIER_LOCKED': (403, ApiErrorCode.tierLocked),
        'TIER_NOT_REVEALED': (403, ApiErrorCode.tierNotRevealed),
        'TIER_ALREADY_COMPLETED': (409, ApiErrorCode.tierAlreadyCompleted),
        'USER_BLOCKED': (403, ApiErrorCode.userBlocked),
        'ACCOUNT_SUSPENDED': (403, ApiErrorCode.accountSuspended),
        'NOT_FOUND': (404, ApiErrorCode.notFound),
        'CONFLICT': (409, ApiErrorCode.conflict),
        'ALREADY_ANSWERED': (409, ApiErrorCode.alreadyAnswered),
        'ALREADY_MATCHED': (409, ApiErrorCode.alreadyMatched),
        'EMAIL_ALREADY_EXISTS': (409, ApiErrorCode.emailAlreadyExists),
        'RATE_LIMIT_EXCEEDED': (429, ApiErrorCode.rateLimitExceeded),
        'DAILY_SUGGESTION_LIMIT_REACHED': (
          429,
          ApiErrorCode.dailySuggestionLimitReached,
        ),
        'INTERNAL_ERROR': (500, ApiErrorCode.internalError),
      };

      for (final entry in cases.entries) {
        final (statusCode, expectedCode) = entry.value;
        final dioError = DioException(
          requestOptions: requestOptions,
          type: DioExceptionType.badResponse,
          response: Response<Map<String, dynamic>>(
            requestOptions: requestOptions,
            statusCode: statusCode,
            data: <String, dynamic>{
              'statusCode': statusCode,
              'errorCode': entry.key,
              'message': 'Erreur test',
              'details': <String, dynamic>{'field': 'value'},
              'timestamp': '2026-11-28T10:30:00.000Z',
              'requestId': 'req-123',
            },
          ),
        );

        final failure = AppFailureMapper.fromDioException(dioError);
        expect(failure, isA<ApiFailure>());
        final apiFailure = failure as ApiFailure;
        expect(apiFailure.code, expectedCode);
        expect(apiFailure.rawCode, entry.key);
        expect(apiFailure.statusCode, statusCode);
        expect(apiFailure.requestId, 'req-123');
        expect(apiFailure.details['field'], 'value');
      }
    });

    test('falls back to HTTP statusCode when payload is not JSON map', () {
      final dioError = DioException(
        requestOptions: requestOptions,
        type: DioExceptionType.badResponse,
        response: Response<String>(
          requestOptions: requestOptions,
          statusCode: 403,
          data: 'Forbidden',
        ),
      );

      final failure = AppFailureMapper.fromDioException(dioError) as ApiFailure;
      expect(failure.code, ApiErrorCode.forbidden);
      expect(failure.statusCode, 403);
    });

    test('maps transport timeout, network error, and cancel', () {
      expect(
        AppFailureMapper.fromDioException(
          DioException(
            requestOptions: requestOptions,
            type: DioExceptionType.receiveTimeout,
          ),
        ),
        const AppFailure.timeout(),
      );

      expect(
        AppFailureMapper.fromDioException(
          DioException(
            requestOptions: requestOptions,
            type: DioExceptionType.connectionError,
            message: 'Socket closed',
          ),
        ),
        const AppFailure.network(detail: 'Socket closed'),
      );

      expect(
        AppFailureMapper.fromDioException(
          DioException(
            requestOptions: requestOptions,
            type: DioExceptionType.cancel,
          ),
        ),
        const AppFailure.cancelled(),
      );
    });

    test('resolves French localized messages for failures', () async {
      final l10n = await AppLocalizations.delegate.load(const Locale('fr'));

      const tierNotRevealed = AppFailure.api(
        code: ApiErrorCode.tierNotRevealed,
        rawCode: 'TIER_NOT_REVEALED',
        statusCode: 403,
      );
      expect(
        tierNotRevealed.toLocalizedMessage(l10n),
        l10n.errorTierNotRevealed,
      );

      const underage = AppFailure.api(
        code: ApiErrorCode.underageNotAllowed,
        rawCode: 'UNDERAGE_NOT_ALLOWED',
        statusCode: 403,
      );
      expect(underage.toLocalizedMessage(l10n), l10n.errorUnderage);

      expect(
        const AppFailure.timeout().toLocalizedMessage(l10n),
        l10n.errorTimeout,
      );
      expect(
        const AppFailure.network().toLocalizedMessage(l10n),
        l10n.errorNetwork,
      );
    });
  });
}
