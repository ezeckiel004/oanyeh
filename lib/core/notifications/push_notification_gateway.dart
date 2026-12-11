import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'push_notification_payload.dart';

/// Top-level background FCM handler required by `firebase_messaging`.
@pragma('vm:entry-point')
Future<void> oanyehFirebaseBackgroundHandler(RemoteMessage message) async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp();
    }
  } catch (_) {
    // Best-effort initialization in isolated background engine.
  }
}

/// Abstract platform push gateway so tests run without real Firebase native bindings.
abstract interface class PushNotificationGateway {
  String get platformWireName;

  Future<bool> ensureInitialized();

  Future<bool> requestPermission();

  Future<String?> getToken();

  Stream<String> get onTokenRefresh;

  Stream<PushNotificationMessage> get onForegroundMessage;

  Stream<PushNotificationMessage> get onNotificationOpened;

  Future<PushNotificationMessage?> getInitialMessage();
}

/// Production Firebase Cloud Messaging implementation for Android & iOS.
class FirebasePushNotificationGateway implements PushNotificationGateway {
  FirebasePushNotificationGateway();

  bool _initialized = false;
  bool _backgroundHandlerRegistered = false;

  @override
  String get platformWireName {
    if (kIsWeb) {
      return 'WEB';
    }
    return defaultTargetPlatform == TargetPlatform.iOS ? 'IOS' : 'ANDROID';
  }

  @override
  Future<bool> ensureInitialized() async {
    if (_initialized) {
      return true;
    }
    if (kIsWeb) {
      return false;
    }
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return false;
    }

    try {
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp();
      }
      if (!_backgroundHandlerRegistered) {
        FirebaseMessaging.onBackgroundMessage(oanyehFirebaseBackgroundHandler);
        _backgroundHandlerRegistered = true;
      }
      _initialized = true;
      return true;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    } on UnsupportedError {
      return false;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<bool> requestPermission() async {
    if (!await ensureInitialized()) {
      return false;
    }
    try {
      final settings = await FirebaseMessaging.instance.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      return settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<String?> getToken() async {
    if (!await ensureInitialized()) {
      return null;
    }
    try {
      // firebase-admin sendEachForMulticast requires the FCM registration token
      // (register()/onRegistered only emits the Firebase Installation ID / FID).
      // ignore: deprecated_member_use
      final token = await FirebaseMessaging.instance.getToken();
      final trimmed = token?.trim();
      if (kDebugMode) {
        debugPrint(
          '[OanyehPush] FCM getToken: ${trimmed != null && trimmed.isNotEmpty ? 'obtained' : 'empty'}',
        );
      }
      return (trimmed != null && trimmed.isNotEmpty) ? trimmed : null;
    } catch (error) {
      if (kDebugMode) {
        debugPrint('[OanyehPush] FCM getToken error: $error');
      }
      return null;
    }
  }

  @override
  Stream<String> get onTokenRefresh {
    if (!_initialized) {
      return const Stream<String>.empty();
    }
    // ignore: deprecated_member_use
    return FirebaseMessaging.instance.onTokenRefresh;
  }

  @override
  Stream<PushNotificationMessage> get onForegroundMessage {
    if (!_initialized) {
      return const Stream<PushNotificationMessage>.empty();
    }
    return FirebaseMessaging.onMessage.map(_toPayload);
  }

  @override
  Stream<PushNotificationMessage> get onNotificationOpened {
    if (!_initialized) {
      return const Stream<PushNotificationMessage>.empty();
    }
    return FirebaseMessaging.onMessageOpenedApp.map(_toPayload);
  }

  @override
  Future<PushNotificationMessage?> getInitialMessage() async {
    if (!await ensureInitialized()) {
      return null;
    }
    try {
      final initial = await FirebaseMessaging.instance.getInitialMessage();
      return initial == null ? null : _toPayload(initial);
    } catch (_) {
      return null;
    }
  }

  static PushNotificationMessage _toPayload(RemoteMessage message) {
    return PushNotificationMessage.fromRaw(
      title: message.notification?.title ?? message.data['title']?.toString(),
      body: message.notification?.body ?? message.data['body']?.toString(),
      data: message.data,
    );
  }
}
