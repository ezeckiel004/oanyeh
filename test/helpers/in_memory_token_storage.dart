import 'package:oanyeh/core/storage/secure_token_storage.dart';

/// In-memory [TokenStorage] implementation for unit and widget tests.
class InMemoryTokenStorage implements TokenStorage {
  InMemoryTokenStorage({
    String? accessToken,
    String? refreshToken,
    String? cachedUserJson,
  })  : _currentAccessToken = accessToken,
        _currentRefreshToken = refreshToken,
        _storedUserJson = cachedUserJson;

  String? _currentAccessToken;
  String? _currentRefreshToken;
  String? _storedUserJson;

  int clearCallCount = 0;
  int saveCallCount = 0;

  @override
  Future<String?> readAccessToken() async => _currentAccessToken;

  @override
  Future<String?> readRefreshToken() async => _currentRefreshToken;

  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    saveCallCount++;
    _currentAccessToken = accessToken;
    _currentRefreshToken = refreshToken;
  }

  @override
  Future<void> saveCachedUserJson(String userJson) async {
    _storedUserJson = userJson;
  }

  @override
  Future<String?> readCachedUserJson() async => _storedUserJson;

  @override
  Future<void> clear() async {
    clearCallCount++;
    _currentAccessToken = null;
    _currentRefreshToken = null;
    _storedUserJson = null;
  }

  @override
  Future<bool> hasTokens() async =>
      _currentAccessToken != null && _currentAccessToken!.isNotEmpty;

  @override
  Future<bool> hasAnyTokens() async =>
      (_currentAccessToken != null && _currentAccessToken!.isNotEmpty) ||
      (_currentRefreshToken != null && _currentRefreshToken!.isNotEmpty);
}
