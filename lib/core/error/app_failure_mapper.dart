import 'package:dio/dio.dart';

import 'app_failure.dart';

/// Maps transport exceptions (`DioException`, HTTP `ApiErrorResponse` payloads)
/// into typed [AppFailure] values.
abstract final class AppFailureMapper {
  static AppFailure fromError(Object error) {
    if (error is AppFailure) {
      return error;
    }
    if (error is DioException) {
      return fromDioException(error);
    }
    return AppFailure.unexpected(detail: error.toString());
  }

  static AppFailure fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return const AppFailure.timeout();
      case DioExceptionType.cancel:
        return const AppFailure.cancelled();
      case DioExceptionType.connectionError:
        return AppFailure.network(detail: error.message);
      case DioExceptionType.badCertificate:
        return AppFailure.network(detail: error.message);
      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 500;
        return fromResponseData(
          statusCode: statusCode,
          data: error.response?.data,
        );
      case DioExceptionType.unknown:
        if (error.response != null) {
          return fromResponseData(
            statusCode: error.response?.statusCode ?? 500,
            data: error.response?.data,
          );
        }
        return AppFailure.network(detail: error.message);
    }
  }

  static AppFailure fromResponseData({
    required int statusCode,
    required Object? data,
  }) {
    if (data is Map<Object?, Object?>) {
      final rawCode = data['errorCode']?.toString();
      final serverMessage = data['message']?.toString();
      final requestId = data['requestId']?.toString();
      final rawDetails = data['details'];
      final details = <String, Object?>{};
      if (rawDetails is Map<Object?, Object?>) {
        for (final entry in rawDetails.entries) {
          if (entry.key != null) {
            details[entry.key.toString()] = entry.value;
          }
        }
      }

      final resolvedCode = ApiErrorCode.fromWireName(
        rawCode,
        statusCode: statusCode,
      );

      return AppFailure.api(
        code: resolvedCode,
        rawCode: rawCode ?? resolvedCode.wireName,
        statusCode: statusCode,
        serverMessage: serverMessage,
        requestId: requestId,
        details: details,
      );
    }

    final fallbackCode = ApiErrorCode.fromWireName(
      null,
      statusCode: statusCode,
    );
    return AppFailure.api(
      code: fallbackCode,
      rawCode: fallbackCode.wireName,
      statusCode: statusCode,
    );
  }
}
