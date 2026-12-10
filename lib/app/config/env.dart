/// Runtime configuration loaded from `--dart-define` / `--dart-define-from-file`.
abstract final class EnvConfig {
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://oanyeh-api.onrender.com',
  );

  static const String wsBaseUrl = String.fromEnvironment(
    'WS_BASE_URL',
    defaultValue: 'https://oanyeh-api.onrender.com',
  );

  static const String appEnv = String.fromEnvironment(
    'APP_ENV',
    defaultValue: 'development',
  );

  static const String termsVersion = String.fromEnvironment(
    'TERMS_VERSION',
    defaultValue: '2026-11',
  );

  static const String privacyVersion = String.fromEnvironment(
    'PRIVACY_VERSION',
    defaultValue: '2026-11',
  );
}
