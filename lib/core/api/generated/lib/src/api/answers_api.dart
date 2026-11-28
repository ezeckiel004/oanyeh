//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

import 'dart:async';

// ignore: unused_import
import 'dart:convert';
import 'package:oanyeh_api/src/deserialize.dart';
import 'package:dio/dio.dart';

import 'package:oanyeh_api/src/model/api_error_response.dart';
import 'package:oanyeh_api/src/model/submit_answer_request.dart';
import 'package:oanyeh_api/src/model/submit_answer_response.dart';
import 'package:oanyeh_api/src/model/tier_revelation_response.dart';

class AnswersApi {

  final Dio _dio;

  const AnswersApi(this._dio);

  /// UNIQUE route retournant les réponses du partenaire (R1). Retourne impérativement 403 TIER_NOT_REVEALED tant que les DEUX participants n&#39;ont pas répondu à toutes les questions du palier. 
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
  /// Returns a [Future] containing a [Response] with a [TierRevelationResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<TierRevelationResponse>> answersGetTierRevelation({ 
    required String journeyId,
    required int tierNumber,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/v1/journeys/{journeyId}/tiers/{tierNumber}/revelation'.replaceAll('{' r'journeyId' '}', Uri.encodeComponent(journeyId.toString()),).replaceAll('{' r'tierNumber' '}', Uri.encodeComponent(tierNumber.toString()),);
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

    TierRevelationResponse? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<TierRevelationResponse, TierRevelationResponse>(rawData, 'TierRevelationResponse', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<TierRevelationResponse>(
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

  /// Soumet la réponse de l&#39;utilisateur à une question du palier actif. R1 : ne retourne jamais la réponse du partenaire. R2 : débloque le palier suivant atomiquement si cette réponse clôt le palier pour les deux. 
  /// 
  ///
  /// Parameters:
  /// * [journeyId] 
  /// * [tierNumber] 
  /// * [journeyQuestionId] 
  /// * [submitAnswerRequest] 
  /// * [cancelToken] - A [CancelToken] that can be used to cancel the operation
  /// * [headers] - Can be used to add additional headers to the request
  /// * [extras] - Can be used to add flags to the request
  /// * [validateStatus] - A [ValidateStatus] callback that can be used to determine request success based on the HTTP status of the response
  /// * [onSendProgress] - A [ProgressCallback] that can be used to get the send progress
  /// * [onReceiveProgress] - A [ProgressCallback] that can be used to get the receive progress
  ///
  /// Returns a [Future] containing a [Response] with a [SubmitAnswerResponse] as data
  /// Throws [DioException] if API call or serialization fails
  Future<Response<SubmitAnswerResponse>> answersSubmitAnswer({ 
    required String journeyId,
    required int tierNumber,
    required String journeyQuestionId,
    required SubmitAnswerRequest submitAnswerRequest,
    CancelToken? cancelToken,
    Map<String, dynamic>? headers,
    Map<String, dynamic>? extra,
    ValidateStatus? validateStatus,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    final _path = r'/api/v1/journeys/{journeyId}/tiers/{tierNumber}/questions/{journeyQuestionId}/answer'.replaceAll('{' r'journeyId' '}', Uri.encodeComponent(journeyId.toString()),).replaceAll('{' r'tierNumber' '}', Uri.encodeComponent(tierNumber.toString()),).replaceAll('{' r'journeyQuestionId' '}', Uri.encodeComponent(journeyQuestionId.toString()),);
    final _options = Options(
      method: r'POST',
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
      contentType: 'application/json',
      validateStatus: validateStatus,
    );

    dynamic _bodyData;

    try {
      _bodyData = jsonEncode(submitAnswerRequest);

    } catch(error, stackTrace) {
      throw DioException(
         requestOptions: _options.compose(
          _dio.options,
          _path,
        ),
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    final _response = await _dio.request<Object>(
      _path,
      data: _bodyData,
      options: _options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );

    SubmitAnswerResponse? _responseData;

    try {
final rawData = _response.data;
_responseData = rawData == null ? null : deserialize<SubmitAnswerResponse, SubmitAnswerResponse>(rawData, 'SubmitAnswerResponse', growable: true);

    } catch (error, stackTrace) {
      throw DioException(
        requestOptions: _response.requestOptions,
        response: _response,
        type: DioExceptionType.unknown,
        error: error,
        stackTrace: stackTrace,
      );
    }

    return Response<SubmitAnswerResponse>(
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
