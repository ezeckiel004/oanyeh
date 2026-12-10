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
    : _storage = storage ??
          const FlutterSecureStorage(
            aOptions: AndroidOptions(encryptedSharedPreferences: true),
          );

  static const String _accessTokenKey = 'oanyeh_access_token';
  static const String _refreshTokenKey = 'oanyeh_refresh_token';
  static const String _cachedUserKey = 'oanyeh_cached_user_json';

  final FlutterSecureStorage _storage;

  @override
  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);

  @override
  Future<String?> readRefreshToken() => _storage.read(key: _refreshTokenKey);

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await Future.wait<void>(<Future<void>>[
      _storage.write(key: _accessTokenKey, value: accessToken),
      _storage.write(key: _refreshTokenKey, value: refreshToken),
    ]);
  }

  @override
  Future<void> saveCachedUserJson(String userJson) =>
      _storage.write(key: _cachedUserKey, value: userJson);

  @override
  Future<String?> readCachedUserJson() => _storage.read(key: _cachedUserKey);

  @override
  Future<void> clear() async {
    await Future.wait<void>(<Future<void>>[
      _storage.delete(key: _accessTokenKey),
      _storage.delete(key: _refreshTokenKey),
      _storage.delete(key: _cachedUserKey),
    ]);
  }

  @override
  Future<bool> hasTokens() async {
    final accessToken = await readAccessToken();
    return accessToken != null && accessToken.isNotEmpty;
  }

  @override
  Future<bool> hasAnyTokens() async {
    final results = await Future.wait<String?>(<Future<String?>>[
      readAccessToken(),
      readRefreshToken(),
    ]);
    return results.any((String? t) => t != null && t.isNotEmpty);
  }
}
