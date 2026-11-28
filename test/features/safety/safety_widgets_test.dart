import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:oanyeh/app/router/app_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/features/safety/data/safety_data_providers.dart';
import 'package:oanyeh/features/safety/domain/entities/blocked_user.dart';
import 'package:oanyeh/features/safety/domain/entities/delete_account_input.dart';
import 'package:oanyeh/features/safety/domain/entities/safety_enums.dart';
import 'package:oanyeh/features/safety/presentation/pages/blocked_users_page.dart';
import 'package:oanyeh/features/safety/presentation/pages/delete_account_page.dart';
import 'package:oanyeh/features/safety/presentation/pages/report_page.dart';
import 'package:oanyeh/features/safety/presentation/pages/safety_page.dart';
import 'package:oanyeh/features/safety/presentation/providers/safety_notifier.dart';
import 'package:oanyeh/features/safety/presentation/safety_routes.dart';
import 'package:oanyeh/features/safety/presentation/widgets/safety_export_card.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

import 'safety_notifier_test.dart';

Widget _buildSafetyRouterApp({
  required ProviderContainer container,
  String initialLocation = AppRoutes.safety,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      ...safetyRoutes,
      GoRoute(
        path: AppRoutes.consents,
        builder: (_, _) => const Scaffold(body: Text('CONSENTS_TARGET')),
      ),
      GoRoute(
        path: AppRoutes.login,
        builder: (_, _) => const Scaffold(body: Text('LOGIN_TARGET')),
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
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SafetyPage & GDPR JSON export (R1 & R4)', () {
    testWidgets(
      'navigates to sub-pages and exports/copies RGPD JSON without partner data',
      (WidgetTester tester) async {
        String? clipboardContent;
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          (MethodCall methodCall) async {
            if (methodCall.method == 'Clipboard.setData') {
              final args = methodCall.arguments as Map<dynamic, dynamic>;
              clipboardContent = args['text'] as String?;
            }
            return null;
          },
        );
        addTearDown(() {
          tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            SystemChannels.platform,
            null,
          );
        });

        final fakeRepo = FakeSafetyRepository();
        final container = ProviderContainer(
          overrides: <Override>[
            safetyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildSafetyRouterApp(
            container: container,
            initialLocation: AppRoutes.safety,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Sécurité & RGPD'), findsOneWidget);

        // Trigger GDPR export.
        final exportBtn = find.byKey(SafetyExportCard.exportButtonKey);
        await tester.ensureVisible(exportBtn);
        await tester.tap(exportBtn);
        await tester.pumpAndSettle();

        expect(fakeRepo.exportMyDataCalls, 1);
        expect(
          find.text('Votre archive RGPD a été générée localement.'),
          findsOneWidget,
        );
        expect(find.text('Compte : sarah@exemple.fr'), findsOneWidget);
        expect(find.text('Profil : Sarah'), findsOneWidget);
        expect(find.text('1 consentement(s)'), findsOneWidget);
        expect(find.text('1 réponse(s) personnelle(s)'), findsOneWidget);
        expect(find.text('1 message(s) envoyé(s)'), findsOneWidget);
        expect(find.byKey(SafetyExportCard.jsonPreviewKey), findsOneWidget);

        // Copy JSON to clipboard.
        final copyBtn = find.byKey(SafetyExportCard.copyJsonButtonKey);
        await tester.ensureVisible(copyBtn);
        await tester.tap(copyBtn);
        await tester.pumpAndSettle();

        expect(clipboardContent, isNotNull);
        expect(clipboardContent, contains('"email": "sarah@exemple.fr"'));
        expect(clipboardContent, isNot(contains('partnerAnswer')));
        expect(
          find.text("L'archive JSON a été copiée dans le presse-papiers."),
          findsOneWidget,
        );

        // Navigate to ReportPage and back.
        await tester.ensureVisible(find.byKey(SafetyPage.reportNavButtonKey));
        await tester.tap(find.byKey(SafetyPage.reportNavButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('Signaler un utilisateur'), findsOneWidget);

        await tester.tap(find.byTooltip('Retour'));
        await tester.pumpAndSettle();

        // Navigate to ConsentsPage and back.
        await tester.ensureVisible(find.byKey(SafetyPage.consentsNavButtonKey));
        await tester.tap(find.byKey(SafetyPage.consentsNavButtonKey));
        await tester.pumpAndSettle();
        expect(find.text('CONSENTS_TARGET'), findsOneWidget);
      },
    );

    testWidgets('shows localized error banner when GDPR export fails', (
      WidgetTester tester,
    ) async {
      final fakeRepo = FakeSafetyRepository()
        ..nextExportError = const AppFailure.api(
          code: ApiErrorCode.rateLimitExceeded,
          rawCode: 'RATE_LIMIT_EXCEEDED',
          statusCode: 429,
        );
      final container = ProviderContainer(
        overrides: <Override>[
          safetyRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        _buildSafetyRouterApp(
          container: container,
          initialLocation: AppRoutes.safety,
        ),
      );
      await tester.pumpAndSettle();

      final exportBtn = find.byKey(SafetyExportCard.exportButtonKey);
      await tester.ensureVisible(exportBtn);
      await tester.tap(exportBtn);
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Trop de tentatives. Patientez quelques instants avant de réessayez.'
              .replaceAll('réessayez', 'réessayer'),
        ),
        findsOneWidget,
      );
    });
  });

  group('BlockedUsersPage', () {
    testWidgets(
      'handles load failure retry, unblocking confirmation dialog, and empty state',
      (WidgetTester tester) async {
        final fakeRepo = FakeSafetyRepository()
          ..nextError = const AppFailure.network(detail: 'offline');
        final container = ProviderContainer(
          overrides: <Override>[
            safetyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildSafetyRouterApp(
            container: container,
            initialLocation: AppRoutes.blockedUsers,
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.text('Impossible de charger la liste des blocages'),
          findsOneWidget,
        );

        fakeRepo.nextError = null;
        await tester.tap(find.byKey(BlockedUsersPage.retryButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('David'), findsOneWidget);

        // Tap unblock -> cancel keeps user in list.
        const targetId = '22222222-2222-4222-8222-222222222222';
        await tester.tap(find.byKey(BlockedUsersPage.unblockButtonKey(targetId)));
        await tester.pumpAndSettle();
        expect(find.text('Débloquer David ?'), findsOneWidget);
        await tester.tap(find.byKey(BlockedUsersPage.unblockCancelButtonKey));
        await tester.pumpAndSettle();
        expect(fakeRepo.unblockUserCalls, 0);
        expect(find.text('David'), findsOneWidget);

        // Tap unblock -> confirm removes user and shows empty state.
        await tester.tap(find.byKey(BlockedUsersPage.unblockButtonKey(targetId)));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(BlockedUsersPage.unblockConfirmButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.unblockUserCalls, 1);
        expect(fakeRepo.lastUnblockedUserId, targetId);
        expect(find.text('Le blocage a été levé.'), findsOneWidget);
        expect(find.text('Aucun utilisateur bloqué'), findsOneWidget);
      },
    );

    testWidgets('shows multiple blocked users cleanly', (
      WidgetTester tester,
    ) async {
      final fakeRepo = FakeSafetyRepository()
        ..blockedUsersResult = <BlockedUser>[
          BlockedUser(
            blockedUserId: 'u1',
            displayName: 'David',
            createdAt: DateTime.utc(2026, 11, 20),
          ),
          BlockedUser(
            blockedUserId: 'u2',
            displayName: 'Luc',
            createdAt: DateTime.utc(2026, 11, 21),
          ),
        ];
      final container = ProviderContainer(
        overrides: <Override>[
          safetyRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        _buildSafetyRouterApp(
          container: container,
          initialLocation: AppRoutes.blockedUsers,
        ),
      );
      await tester.pumpAndSettle();
      await tester.pump(const Duration(milliseconds: 400));

      expect(find.text('David'), findsOneWidget);
      expect(find.text('Luc'), findsOneWidget);
    });
  });

  group('ReportPage', () {
    testWidgets(
      'validates UUIDs, lets user choose context/reason/details/alsoBlock, and submits report',
      (WidgetTester tester) async {
        final fakeRepo = FakeSafetyRepository();
        final container = ProviderContainer(
          overrides: <Override>[
            safetyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildSafetyRouterApp(
            container: container,
            initialLocation: AppRoutes.report,
          ),
        );
        await tester.pumpAndSettle();

        // Empty userId -> validation prevents submission.
        await tester.ensureVisible(find.byKey(ReportPage.submitButtonKey));
        await tester.tap(find.byKey(ReportPage.submitButtonKey));
        await tester.pumpAndSettle();
        expect(fakeRepo.createReportCalls, 0);
        expect(
          find.text("Veuillez renseigner l'identifiant de l'utilisateur à signaler."),
          findsOneWidget,
        );

        // Invalid UUID -> validation error.
        await tester.ensureVisible(find.byKey(ReportPage.userIdFieldKey));
        await tester.enterText(find.byKey(ReportPage.userIdFieldKey), 'abc');
        await tester.ensureVisible(find.byKey(ReportPage.submitButtonKey));
        await tester.tap(find.byKey(ReportPage.submitButtonKey));
        await tester.pumpAndSettle();
        expect(
          find.text("L'identifiant utilisateur doit être un UUID valide."),
          findsOneWidget,
        );

        // Fill valid UUID and switch to CHAT_MESSAGE context.
        const reportedId = '22222222-2222-4222-8222-222222222222';
        const messageId = '66666666-6666-4666-8666-666666666666';
        await tester.ensureVisible(find.byKey(ReportPage.userIdFieldKey));
        await tester.enterText(
          find.byKey(ReportPage.userIdFieldKey),
          reportedId,
        );
        await tester.tap(
          find.byKey(ReportPage.contextChipKey(ReportContextTypeOption.chatMessage)),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(ReportPage.contextIdFieldKey),
          'not-uuid',
        );
        await tester.ensureVisible(find.byKey(ReportPage.submitButtonKey));
        await tester.tap(find.byKey(ReportPage.submitButtonKey));
        await tester.pumpAndSettle();
        expect(
          find.text("L'identifiant du contexte doit être un UUID valide."),
          findsOneWidget,
        );

        await tester.ensureVisible(find.byKey(ReportPage.contextIdFieldKey));
        await tester.enterText(
          find.byKey(ReportPage.contextIdFieldKey),
          messageId,
        );

        // Select reason SPAM_SCAM and add details.
        final spamTile = find.byKey(
          ReportPage.reasonTileKey(ReportReasonOption.spamScam),
        );
        await tester.ensureVisible(spamTile);
        await tester.tap(spamTile);
        await tester.pump();

        await tester.ensureVisible(find.byKey(ReportPage.detailsFieldKey));
        await tester.enterText(
          find.byKey(ReportPage.detailsFieldKey),
          'Lien externe suspect envoyé dans le chat.',
        );

        // Verify "Bloquer également cette personne" is checked by default.
        final checkboxFinder = find.byKey(ReportPage.alsoBlockSwitchKey);
        await tester.ensureVisible(checkboxFinder);
        expect(
          tester.widget<CheckboxListTile>(checkboxFinder).value,
          isTrue,
        );

        await tester.ensureVisible(find.byKey(ReportPage.submitButtonKey));
        await tester.tap(find.byKey(ReportPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.createReportCalls, 1);
        final sent = fakeRepo.lastReportInput!;
        expect(sent.reportedUserId, reportedId);
        expect(sent.contextType, ReportContextTypeOption.chatMessage);
        expect(sent.contextId, messageId);
        expect(sent.reason, ReportReasonOption.spamScam);
        expect(sent.details, 'Lien externe suspect envoyé dans le chat.');
        expect(sent.alsoBlock, isTrue);

        expect(find.text('Signalement enregistré'), findsOneWidget);
        expect(
          find.textContaining('Cette personne a également été bloquée.'),
          findsOneWidget,
        );
      },
    );

    testWidgets('prefills target from query parameters and handles uncheck alsoBlock', (
      WidgetTester tester,
    ) async {
      final fakeRepo = FakeSafetyRepository();
      final container = ProviderContainer(
        overrides: <Override>[
          safetyRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );
      addTearDown(container.dispose);

      await tester.pumpWidget(
        _buildSafetyRouterApp(
          container: container,
          initialLocation:
              '${AppRoutes.report}?reportedUserId=22222222-2222-4222-8222-222222222222&contextType=JOURNEY_ANSWER&displayName=David',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Signalement ciblé : David'), findsOneWidget);

      final checkboxFinder = find.byKey(ReportPage.alsoBlockSwitchKey);
      await tester.ensureVisible(checkboxFinder);
      await tester.tap(checkboxFinder);
      await tester.pump();

      await tester.ensureVisible(find.byKey(ReportPage.submitButtonKey));
      await tester.tap(find.byKey(ReportPage.submitButtonKey));
      await tester.pumpAndSettle();

      expect(fakeRepo.createReportCalls, 1);
      expect(
        fakeRepo.lastReportInput?.contextType,
        ReportContextTypeOption.journeyAnswer,
      );
      expect(fakeRepo.lastReportInput?.alsoBlock, isFalse);
      expect(find.text('Signalement enregistré'), findsOneWidget);
    });
  });

  group('DeleteAccountPage double confirmation (R4)', () {
    testWidgets(
      'enforces password + exact SUPPRIMER keyword, handles 401 error, and purges session on success',
      (WidgetTester tester) async {
        final fakeRepo = FakeSafetyRepository()
          ..nextDeleteError = const AppFailure.api(
            code: ApiErrorCode.unauthorized,
            rawCode: 'UNAUTHORIZED',
            statusCode: 401,
          );
        final container = ProviderContainer(
          overrides: <Override>[
            safetyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);
        container.read(authSessionProvider.notifier).setAuthenticated(true);

        await tester.pumpWidget(
          _buildSafetyRouterApp(
            container: container,
            initialLocation: AppRoutes.deleteAccount,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Supprimer mon compte'), findsOneWidget);
        expect(find.text('Double confirmation requise'), findsOneWidget);

        // Submit empty -> both validators fail.
        await tester.ensureVisible(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.tap(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.deleteAccountCalls, 0);
        expect(
          find.text('Veuillez saisir votre mot de passe actuel.'),
          findsOneWidget,
        );
        expect(
          find.text('Veuillez saisir exactement « SUPPRIMER » pour confirmer.'),
          findsOneWidget,
        );

        // Toggle password visibility and enter lowercase keyword -> rejected.
        await tester.tap(find.byKey(DeleteAccountPage.passwordToggleKey));
        await tester.pump();
        await tester.enterText(
          find.byKey(DeleteAccountPage.passwordFieldKey),
          'MonMotDePasse123!',
        );
        await tester.enterText(
          find.byKey(DeleteAccountPage.keywordFieldKey),
          'supprimer',
        );
        await tester.ensureVisible(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.tap(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.deleteAccountCalls, 0);
        expect(
          find.text('Veuillez saisir exactement « SUPPRIMER » pour confirmer.'),
          findsOneWidget,
        );

        // Enter exact "SUPPRIMER" with wrong server password -> 401 message.
        await tester.enterText(
          find.byKey(DeleteAccountPage.keywordFieldKey),
          'SUPPRIMER',
        );
        await tester.ensureVisible(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.tap(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.deleteAccountCalls, 1);
        expect(
          find.text(
            'Mot de passe incorrect. Vérifiez votre saisie et réessayez.',
          ),
          findsOneWidget,
        );
        expect(container.read(authSessionProvider), isTrue);

        // Correct password -> succeeds, purges session, redirects to login.
        fakeRepo.nextDeleteError = null;
        await tester.ensureVisible(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.tap(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.deleteAccountCalls, 2);
        expect(fakeRepo.localTokensCleared, isTrue);
        expect(container.read(authSessionProvider), isFalse);
        expect(
          container.read(safetyNotifierProvider).accountDeleted,
          isTrue,
        );
        expect(find.text('LOGIN_TARGET'), findsOneWidget);
      },
    );
  });

  group('Phase 3 regression checks', () {
    testWidgets(
      'isolates DeleteAccountPage error from SafetyPage and resets accountDeleted on reopen',
      (WidgetTester tester) async {
        final fakeRepo = FakeSafetyRepository()
          ..nextDeleteError = const AppFailure.api(
            code: ApiErrorCode.unauthorized,
            rawCode: 'UNAUTHORIZED',
            statusCode: 401,
          );
        final container = ProviderContainer(
          overrides: <Override>[
            safetyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildSafetyRouterApp(
            container: container,
            initialLocation: AppRoutes.safety,
          ),
        );
        await tester.pumpAndSettle();

        // Navigate to DeleteAccountPage and trigger a 401 failure.
        await tester.ensureVisible(find.byKey(SafetyPage.deleteNavButtonKey));
        await tester.tap(find.byKey(SafetyPage.deleteNavButtonKey));
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(DeleteAccountPage.passwordFieldKey),
          'wrong-password',
        );
        await tester.enterText(
          find.byKey(DeleteAccountPage.keywordFieldKey),
          'SUPPRIMER',
        );
        await tester.ensureVisible(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.tap(find.byKey(DeleteAccountPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Mot de passe incorrect. Vérifiez votre saisie et réessayez.',
          ),
          findsOneWidget,
        );
        expect(container.read(safetyNotifierProvider).deleteFailure, isNotNull);

        // Return to SafetyPage: error must NOT leak onto SafetyPage and state is reset.
        await tester.tap(find.byTooltip('Retour'));
        await tester.pumpAndSettle();

        expect(find.text('Sécurité & RGPD'), findsOneWidget);
        expect(
          find.text(
            'Mot de passe incorrect. Vérifiez votre saisie et réessayez.',
          ),
          findsNothing,
        );
        expect(
          find.text('Votre session a expiré. Veuillez vous reconnecter.'),
          findsNothing,
        );
        expect(container.read(safetyNotifierProvider).deleteFailure, isNull);

        // Verify accountDeleted is reset when DeleteAccountPage mounts again.
        fakeRepo.nextDeleteError = null;
        await container.read(safetyNotifierProvider.notifier).deleteAccount(
              const DeleteAccountInput(
                currentPassword: 'ok',
                confirmationText: 'SUPPRIMER',
              ),
            );
        expect(container.read(safetyNotifierProvider).accountDeleted, isTrue);

        await tester.ensureVisible(find.byKey(SafetyPage.deleteNavButtonKey));
        await tester.tap(find.byKey(SafetyPage.deleteNavButtonKey));
        await tester.pumpAndSettle();

        expect(container.read(safetyNotifierProvider).accountDeleted, isFalse);
        expect(
          find.text(
            'Votre compte a été supprimé et votre session locale a été purgée.',
          ),
          findsNothing,
        );
      },
    );

    testWidgets(
      'clears and omits hidden contextId when switching back to PROFILE mode',
      (WidgetTester tester) async {
        final fakeRepo = FakeSafetyRepository();
        final container = ProviderContainer(
          overrides: <Override>[
            safetyRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildSafetyRouterApp(
            container: container,
            initialLocation: AppRoutes.report,
          ),
        );
        await tester.pumpAndSettle();

        const reportedId = '22222222-2222-4222-8222-222222222222';
        const messageId = '66666666-6666-4666-8666-666666666666';

        await tester.enterText(
          find.byKey(ReportPage.userIdFieldKey),
          reportedId,
        );
        await tester.tap(
          find.byKey(
            ReportPage.contextChipKey(ReportContextTypeOption.chatMessage),
          ),
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.byKey(ReportPage.contextIdFieldKey),
          messageId,
        );

        // Switch back to PROFILE -> contextId field hides and is cleared/omitted.
        await tester.tap(
          find.byKey(
            ReportPage.contextChipKey(ReportContextTypeOption.profile),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byKey(ReportPage.contextIdFieldKey), findsNothing);

        await tester.ensureVisible(find.byKey(ReportPage.submitButtonKey));
        await tester.tap(find.byKey(ReportPage.submitButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.createReportCalls, 1);
        expect(
          fakeRepo.lastReportInput?.contextType,
          ReportContextTypeOption.profile,
        );
        expect(fakeRepo.lastReportInput?.contextId, isNull);
      },
    );
  });
}
