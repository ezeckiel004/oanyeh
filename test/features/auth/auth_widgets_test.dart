import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/core/widgets/intertwined_rings.dart';
import 'package:oanyeh/features/auth/data/auth_data_providers.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_onboarding_selection.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_session.dart';
import 'package:oanyeh/features/auth/domain/entities/auth_user.dart';
import 'package:oanyeh/features/auth/domain/entities/registration_pending.dart';
import 'package:oanyeh/features/auth/presentation/pages/login_page.dart';
import 'package:oanyeh/features/auth/presentation/pages/register_page.dart';
import 'package:oanyeh/features/auth/presentation/pages/verify_email_page.dart';
import 'package:oanyeh/features/auth/presentation/pages/welcome_page.dart';
import 'package:oanyeh/features/auth/presentation/providers/auth_notifier.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

import 'auth_notifier_test.dart';

Widget _buildTestRouterApp({
  required ProviderContainer container,
  String initialLocation = AppRoutes.welcome,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.welcome,
        builder: (_, _) => const WelcomePage(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (_, _) => const RegisterPage(),
      ),
      GoRoute(
        path: AppRoutes.verifyEmail,
        builder: (_, GoRouterState state) => VerifyEmailPage(
          initialEmail: state.extra is String ? state.extra as String : null,
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, _) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.profileSetup,
        builder: (_, _) => const Scaffold(body: Text('PROFILE_SETUP_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.discovery,
        builder: (_, _) => const Scaffold(body: Text('DISCOVERY_TARGET')),
      ),
    ],
  );

  return UncontrolledProviderScope(
    container: container,
    child: MaterialApp.router(
      theme: OanyehTheme.light,
      locale: const Locale('fr'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    ),
  );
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
    accessToken: 'jwt-access',
    refreshToken: 'jwt-refresh',
    expiresInSeconds: 900,
    user: sampleUser,
  );

  final samplePending = RegistrationPending(
    userId: '11111111-1111-4111-8111-111111111111',
    email: 'sarah@exemple.fr',
    status: AuthAccountStatus.pendingVerification,
    verificationExpiresAt: DateTime.utc(2026, 11, 28, 12, 15),
  );

  group('WelcomePage', () {
    testWidgets(
      'renders rings, French copy, mode/faith options, and navigates to register or login',
      (WidgetTester tester) async {
        final fakeRepo = FakeAuthRepository();
        final container = ProviderContainer(
          overrides: <Override>[
            authRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(container: container),
        );
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.byType(IntertwinedRings), findsOneWidget);
        expect(find.text('OANYEH'), findsOneWidget);
        expect(
          find.text('Des relations qui durent,\npas juste qui matchent.'),
          findsOneWidget,
        );
        expect(find.text('Rencontre sérieuse'), findsOneWidget);
        expect(find.text('Amitié durable'), findsOneWidget);
        expect(find.text('Questions de foi (option)'), findsOneWidget);
        expect(find.text('Commencer'), findsOneWidget);
        expect(find.text("J'ai déjà un compte"), findsOneWidget);

        await tester.tap(find.byKey(WelcomePage.lastingFriendshipOptionKey));
        await tester.pump(const Duration(milliseconds: 250));
        await tester.tap(find.byKey(WelcomePage.faithOptionKey));
        await tester.pump(const Duration(milliseconds: 250));

        final selection =
            container.read(authNotifierProvider).onboardingSelection;
        expect(
          selection.relationshipChoice,
          InitialRelationshipChoice.lastingFriendship,
        );
        expect(selection.faithQuestionsEnabled, isTrue);

        await tester.ensureVisible(find.byKey(WelcomePage.startButtonKey));
        await tester.tap(find.byKey(WelcomePage.startButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Créer votre compte'), findsOneWidget);
        expect(find.text('Amitié durable • Avec questions de foi'), findsOneWidget);

        await tester.tap(find.byTooltip('Retour'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));

        await tester.ensureVisible(find.byKey(WelcomePage.loginButtonKey));
        await tester.tap(find.byKey(WelcomePage.loginButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Bon retour sur OANYEH'), findsOneWidget);

        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 1));
      },
    );
  });

  group('RegisterPage 18+ validation', () {
    testWidgets(
      'shows immediate 18+ warning for underage birthDate, opens policy dialog, and registers adult',
      (WidgetTester tester) async {
        final fakeRepo = FakeAuthRepository()..registerResult = samplePending;
        final container = ProviderContainer(
          overrides: <Override>[
            authRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.register,
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(RegisterPage.emailFieldKey),
          'sarah@exemple.fr',
        );
        await tester.enterText(
          find.byKey(RegisterPage.passwordFieldKey),
          'MotDePasseTresSur2026!',
        );
        await tester.enterText(
          find.byKey(RegisterPage.birthDateFieldKey),
          '01/01/2014',
        );
        await tester.pump();

        expect(find.byKey(RegisterPage.underageBannerKey), findsOneWidget);
        expect(find.byKey(RegisterPage.adultBadgeKey), findsNothing);

        await tester.enterText(
          find.byKey(RegisterPage.birthDateFieldKey),
          '14/05/1997',
        );
        await tester.pump();

        expect(find.byKey(RegisterPage.underageBannerKey), findsNothing);
        expect(find.byKey(RegisterPage.adultBadgeKey), findsOneWidget);

        // Open CGU modal dialog via "Lire".
        await tester.ensureVisible(find.text('Lire').first);
        await tester.tap(find.text('Lire').first);
        await tester.pumpAndSettle();
        expect(
          find.text("Conditions Générales d'Utilisation"),
          findsOneWidget,
        );
        await tester.tap(find.text('Fermer'));
        await tester.pumpAndSettle();

        // Submitting without consents must show consent error and skip API call.
        await tester.ensureVisible(find.byKey(RegisterPage.submitButtonKey));
        await tester.tap(find.byKey(RegisterPage.submitButtonKey));
        await tester.pump();
        expect(fakeRepo.registerCalls, 0);
        expect(
          find.text(
            'Veuillez accepter les CGU et la Politique de Confidentialité pour continuer.',
          ),
          findsOneWidget,
        );

        await tester.ensureVisible(find.byKey(RegisterPage.termsCheckboxKey));
        await tester.tap(find.byKey(RegisterPage.termsCheckboxKey));
        await tester.ensureVisible(find.byKey(RegisterPage.privacyCheckboxKey));
        await tester.tap(find.byKey(RegisterPage.privacyCheckboxKey));
        await tester.pump();

        await tester.ensureVisible(find.byKey(RegisterPage.submitButtonKey));
        await tester.tap(find.byKey(RegisterPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.registerCalls, 1);
        expect(fakeRepo.lastRegisterEmail, 'sarah@exemple.fr');
        expect(fakeRepo.lastRegisterBirthDate, DateTime.utc(1997, 5, 14));
        expect(find.text('Vérifiez votre e-mail'), findsOneWidget);
      },
    );

    testWidgets(
      'displays inline error banner without SnackBar when register fails',
      (WidgetTester tester) async {
        final fakeRepo = FakeAuthRepository()
          ..nextError = const AppFailure.api(
            code: ApiErrorCode.emailAlreadyExists,
            rawCode: 'EMAIL_ALREADY_EXISTS',
            statusCode: 409,
          );
        final container = ProviderContainer(
          overrides: <Override>[
            authRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.register,
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(RegisterPage.emailFieldKey),
          'sarah@exemple.fr',
        );
        await tester.enterText(
          find.byKey(RegisterPage.passwordFieldKey),
          'MotDePasseTresSur2026!',
        );
        await tester.enterText(
          find.byKey(RegisterPage.birthDateFieldKey),
          '14/05/1997',
        );
        await tester.pump();
        await tester.ensureVisible(find.byKey(RegisterPage.termsCheckboxKey));
        await tester.pump();
        await tester.tap(find.byKey(RegisterPage.termsCheckboxKey));
        await tester.pump();
        await tester.ensureVisible(find.byKey(RegisterPage.privacyCheckboxKey));
        await tester.pump();
        await tester.tap(find.byKey(RegisterPage.privacyCheckboxKey));
        await tester.pump();
        await tester.ensureVisible(find.byKey(RegisterPage.submitButtonKey));
        await tester.pump();
        await tester.tap(find.byKey(RegisterPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text('Un compte existe déjà avec cette adresse e-mail.'),
          findsOneWidget,
        );
        expect(find.byType(SnackBar), findsNothing);
      },
    );
  });

  group('VerifyEmailPage (D4 email-only OTP)', () {
    testWidgets(
      'shows contextual 401 invalid code message, handles resend, and navigates to profileSetup',
      (WidgetTester tester) async {
        final fakeRepo = FakeAuthRepository()
          ..nextError = const AppFailure.api(
            code: ApiErrorCode.unauthorized,
            rawCode: 'UNAUTHORIZED',
            statusCode: 401,
          );
        final container = ProviderContainer(
          overrides: <Override>[
            authRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.verifyEmail,
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.text(
            "Vérification par e-mail uniquement — aucun code SMS n'est requis.",
          ),
          findsOneWidget,
        );

        await tester.enterText(
          find.byKey(VerifyEmailPage.emailFieldKey),
          'sarah@exemple.fr',
        );
        await tester.enterText(
          find.byKey(VerifyEmailPage.otpFieldKey),
          '000000',
        );
        await tester.tap(find.byKey(VerifyEmailPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Code de vérification invalide ou expiré. Vérifiez le code reçu par e-mail.',
          ),
          findsOneWidget,
        );

        fakeRepo.nextError = null;
        fakeRepo.verifyOtpResult = sampleSession;

        await tester.ensureVisible(find.byKey(VerifyEmailPage.resendButtonKey));
        await tester.pump();
        await tester.tap(find.byKey(VerifyEmailPage.resendButtonKey));
        await tester.pumpAndSettle();
        expect(fakeRepo.resendCalls, 1);
        expect(
          find.text(
            "Si cette adresse est en attente de vérification, un nouveau code vient d'être envoyé par e-mail.",
          ),
          findsOneWidget,
        );

        await tester.ensureVisible(find.byKey(VerifyEmailPage.otpFieldKey));
        await tester.pump();
        await tester.enterText(
          find.byKey(VerifyEmailPage.otpFieldKey),
          '482910',
        );
        await tester.ensureVisible(find.byKey(VerifyEmailPage.submitButtonKey));
        await tester.pump();
        await tester.tap(find.byKey(VerifyEmailPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.verifyOtpCalls, 2);
        expect(fakeRepo.lastVerifyEmail, 'sarah@exemple.fr');
        expect(fakeRepo.lastVerifyCode, '482910');
        expect(find.text('PROFILE_SETUP_TARGET'), findsOneWidget);
      },
    );
  });

  group('LoginPage', () {
    testWidgets(
      'displays contextual 401 message, 403 verify-email shortcut, and navigates on valid login',
      (WidgetTester tester) async {
        final fakeRepo = FakeAuthRepository()
          ..nextError = const AppFailure.api(
            code: ApiErrorCode.unauthorized,
            rawCode: 'UNAUTHORIZED',
            statusCode: 401,
          );
        final container = ProviderContainer(
          overrides: <Override>[
            authRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.login,
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(LoginPage.emailFieldKey),
          'sarah@exemple.fr',
        );
        await tester.enterText(
          find.byKey(LoginPage.passwordFieldKey),
          'MotDePasseTresSur2026!',
        );
        await tester.tap(find.byKey(LoginPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text('Adresse e-mail ou mot de passe incorrect.'),
          findsOneWidget,
        );

        fakeRepo.nextError = const AppFailure.api(
          code: ApiErrorCode.forbidden,
          rawCode: 'FORBIDDEN',
          statusCode: 403,
        );
        await tester.tap(find.byKey(LoginPage.submitButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('Vérifier mon adresse e-mail'), findsOneWidget);

        fakeRepo.nextError = null;
        fakeRepo.loginResult = AuthSession(
          accessToken: sampleSession.accessToken,
          refreshToken: sampleSession.refreshToken,
          expiresInSeconds: sampleSession.expiresInSeconds,
          user: sampleUser.copyWith(hasCompletedProfile: true),
        );

        await tester.tap(find.byKey(LoginPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.loginCalls, 3);
        expect(find.text('DISCOVERY_TARGET'), findsOneWidget);
      },
    );
  });
}
