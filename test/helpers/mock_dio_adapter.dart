import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

typedef MockHttpHandler = Future<ResponseBody> Function(
  RequestOptions options,
  int callIndex,
);

/// Programmable [HttpClientAdapter] for testing Dio interceptors without network I/O.
class MockDioHttpClientAdapter implements HttpClientAdapter {
  MockDioHttpClientAdapter(this._handler);

  final MockHttpHandler _handler;
  final List<RequestOptions> recordedRequests = <RequestOptions>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final index = recordedRequests.length;
    recordedRequests.add(options);
    return _handler(options, index);
  }

  @override
  void close({bool force = false}) {}

  static ResponseBody jsonResponse(
    Object? body, {
    int statusCode = 200,
    Map<String, List<String>>? headers,
  }) {
    final encoded = body == null ? '' : jsonEncode(body);
    return ResponseBody.fromString(
      encoded,
      statusCode,
      headers: <String, List<String>>{
        Headers.contentTypeHeader: <String>[Headers.jsonContentType],
        ...?headers,
      },
    );
  }
}
