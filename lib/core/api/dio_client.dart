import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import '../../app/config/env.dart';
import '../error/app_failure_mapper.dart';
import '../storage/secure_token_storage.dart';
import 'dio_adapter_stub.dart'
    if (dart.library.js_interop) 'dio_adapter_web.dart';

/// Attaches a unique `X-Request-Id` UUID v4 header to outgoing HTTP requests
/// and ensures bodyless `GET`/`HEAD` requests omit `Content-Type`.
class RequestIdInterceptor extends Interceptor {
  RequestIdInterceptor({Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final Uuid _uuid;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers.putIfAbsent('X-Request-Id', _uuid.v4);
    final method = options.method.toUpperCase();
    if ((method == 'GET' || method == 'HEAD') && options.data == null) {
      options.headers.remove('Content-Type');
      options.headers.remove(Headers.contentTypeHeader);
      options.contentType = null;
    } else if (options.data != null &&
        options.contentType == null &&
        !options.headers.containsKey('Content-Type') &&
        !options.headers.containsKey(Headers.contentTypeHeader)) {
      options.contentType = Headers.jsonContentType;
    }
    handler.next(options);
  }
}

/// Attaches `Authorization: Bearer <token>` and handles `401` token rotation
/// with an anti-burst lock so concurrent `401`s trigger at most one refresh call.
class AuthRefreshInterceptor extends Interceptor {
  AuthRefreshInterceptor({
    required this.tokenStorage,
    required this.dio,
    this.refreshDio,
    this.onSessionExpired,
    this.refreshPath = '/api/v1/auth/refresh',
  });

  static const String _retriedExtraKey = 'oanyeh_auth_retried';

  static const Set<String> _publicAuthPaths = <String>{
    '/api/v1/auth/login',
    '/api/v1/auth/register',
    '/api/v1/auth/verify-contact',
    '/api/v1/auth/resend-verification',
    '/api/v1/auth/refresh',
  };

  final TokenStorage tokenStorage;
  final Dio dio;
  final Dio? refreshDio;
  final VoidCallback? onSessionExpired;
  final String refreshPath;

  Future<String?>? _inFlightRefresh;

  bool _isPublicAuthPath(String path) {
    for (final publicPath in _publicAuthPaths) {
      if (path == publicPath || path.endsWith(publicPath)) {
        return true;
      }
    }
    return false;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (!options.headers.containsKey('Authorization') &&
        !_isPublicAuthPath(options.path)) {
      final accessToken = await tokenStorage.readAccessToken();
      if (accessToken != null && accessToken.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $accessToken';
      }
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final alreadyRetried = err.requestOptions.extra[_retriedExtraKey] == true;

    if (statusCode != 401 ||
        alreadyRetried ||
        _isPublicAuthPath(err.requestOptions.path)) {
      handler.next(err);
      return;
    }

    final newAccessToken = await _getRefreshedAccessToken(
      failedAuthHeader: err.requestOptions.headers['Authorization']?.toString(),
    );

    if (newAccessToken == null || newAccessToken.isEmpty) {
      handler.next(err);
      return;
    }

    final retryOptions = err.requestOptions;
    retryOptions.headers['Authorization'] = 'Bearer $newAccessToken';
    retryOptions.extra = <String, dynamic>{
      ...retryOptions.extra,
      _retriedExtraKey: true,
    };

    try {
      final response = await dio.fetch<dynamic>(retryOptions);
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String?> _getRefreshedAccessToken({String? failedAuthHeader}) async {
    // If another request from the same burst already completed the refresh,
    // reuse the newly stored access token without triggering a second rotation.
    final currentStoredToken = await tokenStorage.readAccessToken();
    if (currentStoredToken != null &&
        currentStoredToken.isNotEmpty &&
        failedAuthHeader != null &&
        failedAuthHeader != 'Bearer $currentStoredToken') {
      return currentStoredToken;
    }

    final existing = _inFlightRefresh;
    if (existing != null) {
      return existing;
    }

    final refreshFuture = _performRefresh();
    _inFlightRefresh = refreshFuture;
    try {
      return await refreshFuture;
    } finally {
      if (identical(_inFlightRefresh, refreshFuture)) {
        _inFlightRefresh = null;
      }
    }
  }

  Future<String?> _performRefresh() async {
    final refreshToken = await tokenStorage.readRefreshToken();
    if (refreshToken == null || refreshToken.isEmpty) {
      await _expireSession();
      return null;
    }

    final client = refreshDio ?? _buildFallbackRefreshDio();
    try {
      final response = await client.post<Map<String, dynamic>>(
        refreshPath,
        data: <String, Object?>{'refreshToken': refreshToken},
      );
      final data = response.data;
      final newAccess = data?['accessToken']?.toString();
      final newRefresh = data?['refreshToken']?.toString();

      if (newAccess == null ||
          newAccess.isEmpty ||
          newRefresh == null ||
          newRefresh.isEmpty) {
        await _expireSession();
        return null;
      }

      await tokenStorage.saveTokens(
        accessToken: newAccess,
        refreshToken: newRefresh,
      );
      return newAccess;
    } on DioException catch (e) {
      final status = e.response?.statusCode;
      if (status == 401 || status == 403) {
        await _expireSession();
      }
      return null;
    }
  }

  Dio _buildFallbackRefreshDio() {
    final client = Dio(
      BaseOptions(
        baseUrl: dio.options.baseUrl,
        connectTimeout: dio.options.connectTimeout,
        receiveTimeout: dio.options.receiveTimeout,
        sendTimeout: dio.options.sendTimeout,
        headers: const <String, Object?>{
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );
    client.httpClientAdapter = dio.httpClientAdapter;
    return client;
  }

  Future<void> _expireSession() async {
    await tokenStorage.clear();
    onSessionExpired?.call();
  }
}

/// Retries idempotent `GET` requests once on transient connection errors and logs
/// R7-safe transport failures in debug mode without leaking headers or payloads.
class TransientGetRetryInterceptor extends Interceptor {
  TransientGetRetryInterceptor({
    required this.dio,
    this.retryDelay = const Duration(milliseconds: 1000),
  });

  static const String _retriedExtraKey = 'oanyeh_get_retried';

  final Dio dio;
  final Duration retryDelay;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final options = err.requestOptions;
    final isGet = options.method.toUpperCase() == 'GET';
    final alreadyRetried = options.extra[_retriedExtraKey] == true;

    if (isGet &&
        !alreadyRetried &&
        err.type == DioExceptionType.connectionError) {
      if (retryDelay > Duration.zero) {
        await Future<void>.delayed(retryDelay);
      }
      options.extra = <String, dynamic>{
        ...options.extra,
        _retriedExtraKey: true,
      };
      try {
        final response = await dio.fetch<dynamic>(options);
        handler.resolve(response);
        return;
      } on DioException catch (retryError) {
        _logDebugFailure(retryError);
        handler.next(retryError);
        return;
      }
    }

    _logDebugFailure(err);
    handler.next(err);
  }

  void _logDebugFailure(DioException err) {
    if (!kDebugMode) {
      return;
    }
    debugPrint(
      '[OanyehHttp] ${err.requestOptions.method} ${err.requestOptions.uri} '
      'failed: type=${err.type.name} status=${err.response?.statusCode} '
      'message=${err.message}',
    );
  }
}

/// Configured HTTP client with `X-Request-Id`, JWT Bearer auth, transient `GET` retry, and 401 refresh.
class DioClient {
  DioClient({
    required TokenStorage tokenStorage,
    String? baseUrl,
    Dio? dio,
    Dio? refreshDio,
    VoidCallback? onSessionExpired,
    Duration getRetryDelay = const Duration(milliseconds: 1000),
  }) : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: baseUrl ?? EnvConfig.apiBaseUrl,
                connectTimeout: const Duration(seconds: 60),
                receiveTimeout: const Duration(seconds: 60),
                sendTimeout: kIsWeb ? null : const Duration(seconds: 60),
                headers: const <String, Object?>{
                  'Accept': 'application/json',
                },
              ),
            ) {
    if (dio == null) {
      configureDioPlatformAdapter(_dio);
    }
    _dio.interceptors.addAll(<Interceptor>[
      RequestIdInterceptor(),
      AuthRefreshInterceptor(
        tokenStorage: tokenStorage,
        dio: _dio,
        refreshDio: refreshDio,
        onSessionExpired: onSessionExpired,
      ),
      TransientGetRetryInterceptor(
        dio: _dio,
        retryDelay: getRetryDelay,
      ),
    ]);
  }

  final Dio _dio;

  Dio get dio => _dio;

  Future<T> runGuarded<T>(Future<T> Function(Dio dio) operation) async {
    try {
      return await operation(_dio);
    } on Object catch (error) {
      throw AppFailureMapper.fromError(error);
    }
  }
}
