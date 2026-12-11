import 'dart:async';

import 'package:flutter/foundation.dart';

import '../error/app_failure.dart';
import 'push_notification_gateway.dart';
import 'push_notification_payload.dart';
import 'push_notification_remote_datasource.dart';

/// Coordinates Firebase permission, FCM token sync/cleanup, foreground banners,
/// and notification-tap navigation without leaking tokens (R7).
class PushNotificationService {
  PushNotificationService({
    required this.gateway,
    required this.remoteDataSource,
  });

  final PushNotificationGateway gateway;
  final PushNotificationRemoteDataSource remoteDataSource;

  final StreamController<PushNotificationMessage> _foregroundController =
      StreamController<PushNotificationMessage>.broadcast();

  StreamSubscription<String>? _tokenRefreshSub;
  StreamSubscription<PushNotificationMessage>? _foregroundSub;
  StreamSubscription<PushNotificationMessage>? _openedSub;

  String? _currentToken;
  bool _initialMessageHandled = false;
  bool _disposed = false;
  void Function(String route)? _onNavigate;

  Stream<PushNotificationMessage> get foregroundMessages =>
      _foregroundController.stream;

  Future<void> syncAuthenticatedSession({
    required void Function(String route) onNavigate,
  }) async {
    _onNavigate = onNavigate;
    if (_disposed) {
      return;
    }

    final ready = await gateway.ensureInitialized();
    if (!ready || _disposed) {
      return;
    }

    _attachListenersIfNeeded();

    await gateway.requestPermission();
    final token = await gateway.getToken();
    if (token != null && token.trim().isNotEmpty) {
      await _registerTokenSafely(token.trim());
    }

    if (!_initialMessageHandled) {
      _initialMessageHandled = true;
      final initial = await gateway.getInitialMessage();
      if (initial?.route != null) {
        _onNavigate?.call(initial!.route!);
      }
    }
  }

  Future<void> unregisterCurrentDevice() async {
    await _detachListeners();
    final token = _currentToken;
    _currentToken = null;
    if (token == null || token.isEmpty) {
      return;
    }
    try {
      await remoteDataSource.unregisterDeviceToken(token: token);
    } on AppFailure {
      // Best-effort cleanup during logout.
    } catch (_) {
      // Ignore unexpected plugin/transport errors on logout.
    }
  }

  void _attachListenersIfNeeded() {
    _tokenRefreshSub ??= gateway.onTokenRefresh.listen((String freshToken) {
      final trimmed = freshToken.trim();
      if (trimmed.isNotEmpty) {
        unawaited(_registerTokenSafely(trimmed));
      }
    });

    _foregroundSub ??=
        gateway.onForegroundMessage.listen((PushNotificationMessage message) {
      if (!_disposed && !_foregroundController.isClosed) {
        _foregroundController.add(message);
      }
    });

    _openedSub ??=
        gateway.onNotificationOpened.listen((PushNotificationMessage message) {
      if (message.route != null) {
        _onNavigate?.call(message.route!);
      }
    });
  }

  Future<void> _registerTokenSafely(String token) async {
    _currentToken = token;
    try {
      await remoteDataSource.registerDeviceToken(
        token: token,
        platform: gateway.platformWireName,
      );
      if (kDebugMode) {
        debugPrint(
          '[OanyehPush] Device push token synced (${gateway.platformWireName}).',
        );
      }
    } on AppFailure catch (failure) {
      if (kDebugMode) {
        debugPrint('[OanyehPush] Token sync AppFailure: $failure');
      }
    } catch (error) {
      if (kDebugMode) {
        debugPrint('[OanyehPush] Token sync unexpected error: $error');
      }
    }
  }

  Future<void> _detachListeners() async {
    await _tokenRefreshSub?.cancel();
    await _foregroundSub?.cancel();
    await _openedSub?.cancel();
    _tokenRefreshSub = null;
    _foregroundSub = null;
    _openedSub = null;
  }

  Future<void> dispose() async {
    _disposed = true;
    await _detachListeners();
    await _foregroundController.close();
  }
}
