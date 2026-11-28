import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/app/router/app_router.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/features/auth/data/auth_data_providers.dart';
import 'package:oanyeh/features/auth/domain/entities/age_policy.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_input_validators.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_onboarding_selection.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_session.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_user.dart';
import 'package:oanyeh/features/auth/domain/entities/registration_pending.dart';
import 'package:oanyeh/features/auth/domain/repositories/auth_repository.dart';
import 'package:oanyeh/features/auth/presentation/providers/auth_notifier.dart';

class FakeAuthRepository implements AuthRepository {
  RegistrationPending? registerResult;
  AuthSession? verifyOtpResult;
  AuthSession? loginResult;
  AuthSession? restoreSessionResult;
  AuthUser? meResult;
  AppFailure? nextError;

  int registerCalls = 0;
  int verifyOtpCalls = 0;
  int resendCalls = 0;
  int loginCalls = 0;
  int logoutCalls = 0;
  int logoutAllCalls = 0;

  String? lastRegisterEmail;
  DateTime? lastRegisterBirthDate;
  String? lastVerifyEmail;
  String? lastVerifyCode;
  String? lastResendEmail;

  @override
  Future<RegistrationPending> register({
    required String email,
    required String password,
    required DateTime birthDate,
    String? phoneE164,
    required String acceptedTermsVersion,
    required String acceptedPrivacyVersion,
  }) async {
    registerCalls++;
    lastRegisterEmail = email;
    lastRegisterBirthDate = birthDate;
    if (nextError != null) {
      throw nextError!;
    }
    return registerResult!;
  }

  @override
  Future<AuthSession> verifyEmailOtp({
    required String email,
    required String code,
  }) async {
    verifyOtpCalls++;
    lastVerifyEmail = email;
    lastVerifyCode = code;
    if (nextError != null) {
      throw nextError!;
    }
    return verifyOtpResult!;
  }

  @override
  Future<void> resendEmailVerification({required String email}) async {
    resendCalls++;
    lastResendEmail = email;
    if (nextError != null) {
      throw nextError!;
    }
  }

  @override
  Future<AuthSession> login({
    required String email,
    required String password,
  }) async {
    loginCalls++;
    if (nextError != null) {
      throw nextError!;
    }
    return loginResult!;
  }

  @override
  Future<AuthSession?> restoreSession() async {
    if (nextError != null) {
      throw nextError!;
    }
    return restoreSessionResult;
  }

  @override
  Future<AuthUser> getMe() async {
    if (nextError != null) {
      throw nextError!;
    }
    return meResult!;
  }

  @override
  Future<void> logout() async {
    logoutCalls++;
  }

  @override
  Future<void> logoutAll() async {
    logoutAllCalls++;
  }
}

void main() {
  final sampleUser = AuthUser(
    id: '11111111-1111-4111-8111-111111111111',
    email: 'sarah@exemple.fr',
    role: AuthAccountRole.user,
    status: AuthAccountStatus.active,
    emailVerified: true,
    phoneVerified: false,
    hasCompletedProfile: false,
    createdAt: DateTime.utc(2026, 11, 28, 10),
  );

  final sampleSession = AuthSession(
    accessToken: 'access-token',
    refreshToken: 'refresh-token',
    expiresInSeconds: 900,
    user: sampleUser,
  );

  final samplePending = RegistrationPending(
    userId: '11111111-1111-4111-8111-111111111111',
    email: 'sarah@exemple.fr',
    status: AuthAccountStatus.pendingVerification,
    verificationExpiresAt: DateTime.utc(2026, 11, 28, 12, 15),
  );

  group('Domain entities & policies', () {
    test('AgePolicy enforces exact 18th UTC birthday boundary and formatting', () {
      final nowUtc = DateTime.utc(2026, 11, 28, 9, 0);

      expect(
        AgePolicy.isAdult(DateTime.utc(2008, 11, 28), nowUtc: nowUtc),
        isTrue,
      );
      expect(
        AgePolicy.isAdult(DateTime.utc(2008, 11, 29), nowUtc: nowUtc),
        isFalse,
      );
      expect(
        AgePolicy.isAdult(DateTime.utc(2008, 12, 1), nowUtc: nowUtc),
        isFalse,
      );
      expect(
        AgePolicy.calculateAgeUtc(DateTime.utc(2008, 11, 29), nowUtc: nowUtc),
        17,
      );
      expect(
        AgePolicy.calculateAgeUtc(DateTime.utc(2008, 11, 28), nowUtc: nowUtc),
        18,
      );
      expect(
        AgePolicy.formatDisplayDate(DateTime.utc(1997, 5, 4)),
        '04/05/1997',
      );
      expect(
        AgePolicy.formatIsoCalendarDate(DateTime.utc(1997, 5, 4)),
        '1997-05-04',
      );
    });

    test('AgePolicy parses valid calendar inputs and rejects invalid ones', () {
      expect(
        AgePolicy.parseCalendarDateInput('14/05/1997'),
        DateTime.utc(1997, 5, 14),
      );
      expect(
        AgePolicy.parseCalendarDateInput('1997-05-14'),
        DateTime.utc(1997, 5, 14),
      );
      expect(AgePolicy.parseCalendarDateInput(''), isNull);
      expect(AgePolicy.parseCalendarDateInput('31/02/1997'), isNull);
      expect(AgePolicy.parseCalendarDateInput('14/05/1899'), isNull);
      expect(AgePolicy.parseCalendarDateInput('14/13/1997'), isNull);
      expect(AgePolicy.parseCalendarDateInput('not-a-date'), isNull);
    });

    test('AuthInputValidators validates email, optional phone E164, and OTP', () {
      expect(AuthInputValidators.isValidEmail('sarah@exemple.fr'), isTrue);
      expect(AuthInputValidators.isValidEmail('invalid'), isFalse);

      expect(AuthInputValidators.isValidOptionalPhoneE164(''), isTrue);
      expect(
        AuthInputValidators.isValidOptionalPhoneE164('+33612345678'),
        isTrue,
      );
      expect(
        AuthInputValidators.isValidOptionalPhoneE164('0612345678'),
        isFalse,
      );

      expect(AuthInputValidators.isValidOtpCode('482910'), isTrue);
      expect(AuthInputValidators.isValidOtpCode('48291'), isFalse);
      expect(AuthInputValidators.isValidOtpCode('48291a'), isFalse);
    });

    test('AuthUser, AuthSession, RegistrationPending, and AuthOnboardingSelection support copyWith and value equality', () {
      final updatedUser = sampleUser.copyWith(
        id: 'id-2',
        email: 'david@exemple.fr',
        role: AuthAccountRole.admin,
        status: AuthAccountStatus.suspended,
        emailVerified: false,
        phoneVerified: true,
        hasCompletedProfile: true,
        createdAt: DateTime.utc(2026, 11, 29),
      );
      expect(updatedUser.id, 'id-2');
      expect(updatedUser.hasCompletedProfile, isTrue);
      expect(sampleUser == sampleUser.copyWith(), isTrue);
      expect(sampleUser.hashCode, sampleUser.copyWith().hashCode);
      expect(sampleUser == updatedUser, isFalse);

      final updatedSession = sampleSession.copyWith(
        accessToken: 'a2',
        refreshToken: 'r2',
        expiresInSeconds: 1800,
        user: updatedUser,
      );
      expect(updatedSession.accessToken, 'a2');
      expect(sampleSession == sampleSession.copyWith(), isTrue);
      expect(sampleSession.hashCode, sampleSession.copyWith().hashCode);
      expect(sampleSession == updatedSession, isFalse);

      final pendingCopy = RegistrationPending(
        userId: samplePending.userId,
        email: samplePending.email,
        status: samplePending.status,
        verificationExpiresAt: samplePending.verificationExpiresAt,
      );
      expect(samplePending == pendingCopy, isTrue);
      expect(samplePending.hashCode, pendingCopy.hashCode);

      const selectionA = AuthOnboardingSelection();
      final selectionB = selectionA.copyWith(
        relationshipChoice: InitialRelationshipChoice.lastingFriendship,
        faithQuestionsEnabled: true,
      );
      expect(selectionA == const AuthOnboardingSelection(), isTrue);
      expect(
        selectionA.hashCode,
        const AuthOnboardingSelection().hashCode,
      );
      expect(selectionA == selectionB, isFalse);
    });
  });

  group('AuthNotifier', () {
    late FakeAuthRepository fakeRepo;
    late ProviderContainer container;

    setUp(() {
      fakeRepo = FakeAuthRepository()
        ..registerResult = samplePending
        ..verifyOtpResult = sampleSession
        ..loginResult = sampleSession;

      container = ProviderContainer(
        overrides: <Override>[
          authRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
    });

    tearDown(() {
      container.dispose();
    });

    test('updates initial relationship mode and faith preference', () {
      final notifier = container.read(authNotifierProvider.notifier);

      expect(
        container.read(authNotifierProvider).onboardingSelection,
        const AuthOnboardingSelection(
          relationshipChoice: InitialRelationshipChoice.seriousDating,
          faithQuestionsEnabled: false,
        ),
      );

      notifier.selectRelationshipChoice(
        InitialRelationshipChoice.lastingFriendship,
      );
      notifier.toggleFaithQuestions();
      expect(
        container.read(authNotifierProvider).onboardingSelection.faithPreferenceName,
        'WITH_FAITH',
      );

      notifier.setFaithQuestionsEnabled(false);
      final updated = container.read(authNotifierProvider).onboardingSelection;
      expect(updated.relationshipModeName, 'FRIENDSHIP');
      expect(updated.faithPreferenceName, 'WITHOUT_FAITH');
    });

    test('register transitions to pendingEmailVerification on success', () async {
      final notifier = container.read(authNotifierProvider.notifier);

      final ok = await notifier.register(
        email: 'sarah@exemple.fr',
        password: 'MotDePasseTresSur2026!',
        birthDate: DateTime.utc(1997, 5, 14),
        acceptedTermsVersion: '2026-11',
        acceptedPrivacyVersion: '2026-11',
      );

      expect(ok, isTrue);
      expect(fakeRepo.registerCalls, 1);
      final state = container.read(authNotifierProvider);
      expect(state.status, AuthFlowStatus.pendingEmailVerification);
      expect(state.pendingRegistration, samplePending);
      expect(state.failure, isNull);
      expect(state.isLoading, isFalse);
      expect(container.read(authSessionProvider), isFalse);
    });

    test('register exposes AppFailure when server rejects underage user', () async {
      fakeRepo.nextError = const AppFailure.api(
        code: ApiErrorCode.underageNotAllowed,
        rawCode: 'UNDERAGE_NOT_ALLOWED',
        statusCode: 403,
      );
      final notifier = container.read(authNotifierProvider.notifier);

      final ok = await notifier.register(
        email: 'mineur@exemple.fr',
        password: 'MotDePasseTresSur2026!',
        birthDate: DateTime.utc(2012, 1, 1),
        acceptedTermsVersion: '2026-11',
        acceptedPrivacyVersion: '2026-11',
      );

      expect(ok, isFalse);
      final state = container.read(authNotifierProvider);
      expect(state.status, AuthFlowStatus.unauthenticated);
      expect(
        state.failure,
        isA<ApiFailure>().having(
          (ApiFailure f) => f.code,
          'code',
          ApiErrorCode.underageNotAllowed,
        ),
      );
      expect(container.read(authSessionProvider), isFalse);
    });

    test('verifyEmailOtp authenticates session and updates router guard', () async {
      final notifier = container.read(authNotifierProvider.notifier);

      final ok = await notifier.verifyEmailOtp(
        email: 'sarah@exemple.fr',
        code: '482910',
      );

      expect(ok, isTrue);
      expect(fakeRepo.verifyOtpCalls, 1);
      expect(fakeRepo.lastVerifyCode, '482910');
      final state = container.read(authNotifierProvider);
      expect(state.status, AuthFlowStatus.authenticated);
      expect(state.session, sampleSession);
      expect(state.pendingRegistration, isNull);
      expect(container.read(authSessionProvider), isTrue);
    });

    test('verifyEmailOtp failure keeps pendingEmailVerification state', () async {
      fakeRepo.nextError = const AppFailure.api(
        code: ApiErrorCode.unauthorized,
        rawCode: 'UNAUTHORIZED',
        statusCode: 401,
      );
      final notifier = container.read(authNotifierProvider.notifier);

      final ok = await notifier.verifyEmailOtp(
        email: 'sarah@exemple.fr',
        code: '000000',
      );

      expect(ok, isFalse);
      final state = container.read(authNotifierProvider);
      expect(state.status, AuthFlowStatus.pendingEmailVerification);
      expect(state.failure, isA<ApiFailure>());
      expect(container.read(authSessionProvider), isFalse);
    });

    test('resendEmailVerification handles success, failure, and clearFeedback', () async {
      final notifier = container.read(authNotifierProvider.notifier);

      final ok = await notifier.resendEmailVerification(
        email: 'sarah@exemple.fr',
      );
      expect(ok, isTrue);
      expect(fakeRepo.resendCalls, 1);
      expect(fakeRepo.lastResendEmail, 'sarah@exemple.fr');
      expect(container.read(authNotifierProvider).isResendingOtp, isFalse);
      expect(container.read(authNotifierProvider).otpResentSuccess, isTrue);

      notifier.clearFeedback();
      expect(container.read(authNotifierProvider).otpResentSuccess, isFalse);

      fakeRepo.nextError = const AppFailure.api(
        code: ApiErrorCode.rateLimitExceeded,
        rawCode: 'RATE_LIMIT_EXCEEDED',
        statusCode: 429,
      );
      final failed = await notifier.resendEmailVerification(
        email: 'sarah@exemple.fr',
      );
      expect(failed, isFalse);
      expect(container.read(authNotifierProvider).isResendingOtp, isFalse);
      expect(container.read(authNotifierProvider).otpResentSuccess, isFalse);
      expect(container.read(authNotifierProvider).failure, isA<ApiFailure>());
    });

    test('login handles failure, success, logout, and logoutAll', () async {
      final notifier = container.read(authNotifierProvider.notifier);

      fakeRepo.nextError = const AppFailure.api(
        code: ApiErrorCode.unauthorized,
        rawCode: 'UNAUTHORIZED',
        statusCode: 401,
      );
      final failedLogin = await notifier.login(
        email: 'sarah@exemple.fr',
        password: 'wrong',
      );
      expect(failedLogin, isFalse);
      expect(container.read(authNotifierProvider).failure, isA<ApiFailure>());
      expect(container.read(authSessionProvider), isFalse);

      fakeRepo.nextError = null;
      final ok = await notifier.login(
        email: 'sarah@exemple.fr',
        password: 'MotDePasseTresSur2026!',
      );
      expect(ok, isTrue);
      expect(container.read(authNotifierProvider).isAuthenticated, isTrue);
      expect(container.read(authSessionProvider), isTrue);

      await notifier.logout();
      expect(fakeRepo.logoutCalls, 1);
      expect(container.read(authNotifierProvider).isAuthenticated, isFalse);
      expect(container.read(authNotifierProvider).session, isNull);
      expect(container.read(authSessionProvider), isFalse);

      await notifier.login(
        email: 'sarah@exemple.fr',
        password: 'MotDePasseTresSur2026!',
      );
      await notifier.logoutAll();
      expect(fakeRepo.logoutAllCalls, 1);
      expect(container.read(authNotifierProvider).isAuthenticated, isFalse);
      expect(container.read(authSessionProvider), isFalse);
    });

    test('restoreSession synchronizes authSessionProvider on success, null, and failure', () async {
      fakeRepo.restoreSessionResult = sampleSession;
      final notifier = container.read(authNotifierProvider.notifier);

      await notifier.restoreSession();
      expect(container.read(authNotifierProvider).isAuthenticated, isTrue);
      expect(container.read(authSessionProvider), isTrue);

      fakeRepo.restoreSessionResult = null;
      await notifier.restoreSession();
      expect(
        container.read(authNotifierProvider).status,
        AuthFlowStatus.unauthenticated,
      );
      expect(container.read(authSessionProvider), isFalse);

      fakeRepo.nextError = const AppFailure.network(detail: 'offline');
      await notifier.restoreSession();
      expect(
        container.read(authNotifierProvider).status,
        AuthFlowStatus.unauthenticated,
      );
      expect(
        container.read(authNotifierProvider).failure,
        const AppFailure.network(detail: 'offline'),
      );
      expect(container.read(authSessionProvider), isFalse);
    });
  });
}
