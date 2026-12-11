import 'dart:math' as math;

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/core/storage/secure_token_storage.dart';

class _RaceSensitiveFakeStorage extends FlutterSecureStorage {
  final Map<String, String> _values = <String, String>{};
  final Set<String> corruptedKeys = <String>{};

  int _inFlightMutations = 0;
  int maxConcurrentMutations = 0;
  int deleteCount = 0;

  @override
  Future<void> write({
    required String key,
    required String? value,
    IOSOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    MacOsOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    _inFlightMutations++;
    maxConcurrentMutations = math.max(
      maxConcurrentMutations,
      _inFlightMutations,
    );
    await Future<void>.delayed(const Duration(milliseconds: 10));
    try {
      if (value == null) {
        _values.remove(key);
      } else {
        _values[key] = value;
      }
      corruptedKeys.remove(key);
    } finally {
      _inFlightMutations--;
    }
  }

  @override
  Future<String?> read({
    required String key,
    IOSOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    MacOsOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    if (corruptedKeys.contains(key)) {
      throw StateError('Simulated WebCrypto OperationError for $key');
    }
    return _values[key];
  }

  @override
  Future<void> delete({
    required String key,
    IOSOptions? iOptions,
    AndroidOptions? aOptions,
    LinuxOptions? lOptions,
    WebOptions? webOptions,
    MacOsOptions? mOptions,
    WindowsOptions? wOptions,
  }) async {
    _inFlightMutations++;
    maxConcurrentMutations = math.max(
      maxConcurrentMutations,
      _inFlightMutations,
    );
    await Future<void>.delayed(const Duration(milliseconds: 5));
    try {
      deleteCount++;
      _values.remove(key);
      corruptedKeys.remove(key);
    } finally {
      _inFlightMutations--;
    }
  }
}

void main() {
  group('SecureTokenStorage', () {
    test(
      'serializes saveTokens and saveCachedUserJson without concurrent writes',
      () async {
        final fake = _RaceSensitiveFakeStorage();
        final storage = SecureTokenStorage(storage: fake);

        await Future.wait<void>(<Future<void>>[
          storage.saveTokens(
            accessToken: 'jwt-access-1',
            refreshToken: 'jwt-refresh-1',
          ),
          storage.saveCachedUserJson('{"id":"u1"}'),
        ]);

        expect(fake.maxConcurrentMutations, 1);
        expect(await storage.readAccessToken(), 'jwt-access-1');
        expect(await storage.readRefreshToken(), 'jwt-refresh-1');
        expect(await storage.readCachedUserJson(), '{"id":"u1"}');
        expect(await storage.hasTokens(), isTrue);
        expect(await storage.hasAnyTokens(), isTrue);
      },
    );

    test(
      'recovers from corrupted ciphertext read by deleting key and returning null',
      () async {
        final fake = _RaceSensitiveFakeStorage()
          ..corruptedKeys.add('oanyeh_access_token');
        final storage = SecureTokenStorage(storage: fake);

        final accessToken = await storage.readAccessToken();

        expect(accessToken, isNull);
        expect(fake.deleteCount, 1);
        expect(fake.corruptedKeys, isEmpty);
        expect(await storage.hasTokens(), isFalse);
      },
    );

    test(
      'clears tokens and cached user sequentially',
      () async {
        final fake = _RaceSensitiveFakeStorage();
        final storage = SecureTokenStorage(storage: fake);

        await storage.saveTokens(
          accessToken: 'jwt-access-1',
          refreshToken: 'jwt-refresh-1',
        );
        await storage.saveCachedUserJson('{"id":"u1"}');

        await storage.clear();

        expect(fake.maxConcurrentMutations, 1);
        expect(fake.deleteCount, 3);
        expect(await storage.readAccessToken(), isNull);
        expect(await storage.readRefreshToken(), isNull);
        expect(await storage.readCachedUserJson(), isNull);
        expect(await storage.hasAnyTokens(), isFalse);
      },
    );
  });
}
