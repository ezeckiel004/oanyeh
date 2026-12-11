import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Persistence contract for JWT access and refresh tokens.
abstract interface class TokenStorage {
  Future<String?> readAccessToken();

  Future<String?> readRefreshToken();

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });

  Future<void> saveCachedUserJson(String userJson);

  Future<String?> readCachedUserJson();

  Future<void> clear();

  Future<bool> hasTokens();

  Future<bool> hasAnyTokens();
}

/// Encrypted token storage backed by [FlutterSecureStorage].
class SecureTokenStorage implements TokenStorage {
  SecureTokenStorage({FlutterSecureStorage? storage})
    : _storage =
          storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
          );

  static const String _accessTokenKey = 'oanyeh_access_token';
  static const String _refreshTokenKey = 'oanyeh_refresh_token';
  static const String _cachedUserKey = 'oanyeh_cached_user_json';

  final FlutterSecureStorage _storage;
  Future<void> _pendingMutation = Future<void>.value();

  Future<void> _enqueueMutation(Future<void> Function() action) {
    final next = _pendingMutation
        .catchError((Object _) {})
        .then((_) => action());
    _pendingMutation = next.catchError((Object _) {});
    return next;
  }

  Future<String?> _safeRead(String key) async {
    await _pendingMutation.catchError((Object _) {});
    try {
      return await _storage.read(key: key);
    } catch (_) {
      await _enqueueMutation(() async {
        try {
          await _storage.delete(key: key);
        } catch (_) {}
      });
      return null;
    }
  }

  @override
  Future<String?> readAccessToken() => _safeRead(_accessTokenKey);

  @override
  Future<String?> readRefreshToken() => _safeRead(_refreshTokenKey);

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) {
    // Write sequentially: flutter_secure_storage_web has a WebCrypto key-init race
    // condition if multiple writes run concurrently on empty localStorage.
    return _enqueueMutation(() async {
      await _storage.write(key: _accessTokenKey, value: accessToken);
      await _storage.write(key: _refreshTokenKey, value: refreshToken);
    });
  }

  @override
  Future<void> saveCachedUserJson(String userJson) => _enqueueMutation(
        () => _storage.write(key: _cachedUserKey, value: userJson),
      );

  @override
  Future<String?> readCachedUserJson() => _safeRead(_cachedUserKey);

  @override
  Future<void> clear() {
    return _enqueueMutation(() async {
      await _storage.delete(key: _accessTokenKey);
      await _storage.delete(key: _refreshTokenKey);
      await _storage.delete(key: _cachedUserKey);
    });
  }

  @override
  Future<bool> hasTokens() async {
    final accessToken = await readAccessToken();
    return accessToken != null && accessToken.isNotEmpty;
  }

  @override
  Future<bool> hasAnyTokens() async {
    final accessToken = await readAccessToken();
    if (accessToken != null && accessToken.isNotEmpty) {
      return true;
    }
    final refreshToken = await readRefreshToken();
    return refreshToken != null && refreshToken.isNotEmpty;
  }
}
