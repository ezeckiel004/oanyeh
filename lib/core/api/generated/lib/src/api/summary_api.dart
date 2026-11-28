//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:oanyeh_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:oanyeh_api/src/model/api_error_response.dart';
import 'package:oanyeh_api/src/model/tier_summary_response.dart';

class SummaryApi {

  final Dio _dio;

  const SummaryApi(this._dio);

  /// Récupère le résumé de compatibilité descriptif (R5) du palier. R1 : retourne 403 TIER_NOT_REVEALED tant que le palier n&#39;est pas complété par les deux. 
  /// 
  ///
  /// Parameters:
  /// * [journeyId] 
  /// * [tierNumber] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [TierSummaryResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TierSummaryResponse>> summaryGetTierSummary({ 
    required String journeyId,
    required int tierNumber,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/v1/journeys/{journeyId}/tiers/{tierNumber}/summary'.replaceAll('{' r'journeyId' '}', Uri.encodeComponent(journeyId.toString()),).replaceAll('{' r'tierNumber' '}', Uri.encodeComponent(tierNumber.toString()),);
    final _options = Options(
      method: r'GET',
      headers: <String, dynamic>{
        ...?headers,
      },
      extra: <String, dynamic>{
        'secure': <Map<String, String>>[
          {
            'type': 'http',
            'scheme': 'bearer',
            'name': 'bearerAuth',
          },
        ],
        ...?extra,
      },
      validateStatus: validateStatus,
    );

    final _response = await _dio.request<Object>(
      _path,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    TierSummaryResponse? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TierSummaryResponse, TierSummaryResponse>(rawData, 'TierSummaryResponse', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TierSummaryResponse>(
      data: _responseData,
      headers: _response.headers,
      isRedirect: _response.isRedirect,
      requestOptions: _response.requestOptions,
      redirects: _response.redirects,
      statusCode: _response.statusCode,
      statusMessage: _response.statusMessage,
      extra: _response.extra,
    );
  }

}
