import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/error/app_failure.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/features/profile/data/profile_data_providers.dart';
import 'package:oanyeh/features/profile/domain/entities/profile_enums.dart';
import 'package:oanyeh/features/profile/domain/entities/user_consent.dart';
import 'package:oanyeh/features/profile/domain/entities/user_profile.dart';
import 'package:oanyeh/features/profile/presentation/pages/consents_page.dart';
import 'package:oanyeh/features/profile/presentation/pages/profile_page.dart';
import 'package:oanyeh/features/profile/presentation/profile_routes.dart';
import 'package:oanyeh/features/profile/presentation/providers/profile_notifier.dart';
import 'package:oanyeh/features/profile/presentation/widgets/faith_consent_dialog.dart';
import 'package:oanyeh/l10n/app_localizations.dart';

import 'profile_notifier_test.dart';

Widget _buildTestRouterApp({
  required ProviderContainer container,
  String initialLocation = AppRoutes.profileSetup,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      ...profileRoutes,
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
  group('ProfilePage setup, intentions/values selection, D7 location & R3 faith consent', () {
    testWidgets(
      'validates required fields, enforces intention/value bounds, saves D7 location and navigates to discovery',
      (WidgetTester tester) async {
        final fakeRepo = FakeProfileRepository();
        final container = ProviderContainer(
          overrides: <Override>[
            profileRepositoryProvider.overrideWithValue(fakeRepo),
            locationLookupServiceProvider.overrideWithValue(
              const _FakeLocationLookupService(results: <CitySuggestion>[]),
            ),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.profileSetup,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Créer votre profil'), findsOneWidget);

        // Submit empty -> validation errors prevent API call.
        await tester.ensureVisible(find.byKey(ProfilePage.saveButtonKey));
        await tester.pump();
        await tester.tap(find.byKey(ProfilePage.saveButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.upsertMyProfileCalls, 0);
        expect(
          find.text('Veuillez saisir votre prénom ou pseudo.'),
          findsOneWidget,
        );
        expect(
          find.text('Sélectionnez entre 1 et 3 intentions.'),
          findsOneWidget,
        );
        expect(
          find.text('Sélectionnez entre 1 et 5 valeurs.'),
          findsOneWidget,
        );

        await tester.ensureVisible(
          find.byKey(ProfilePage.displayNameFieldKey),
        );
        await tester.enterText(
          find.byKey(ProfilePage.displayNameFieldKey),
          'Sarah',
        );
        await tester.enterText(
          find.byKey(ProfilePage.bioFieldKey),
          'À la recherche de profondeur.',
        );
        await tester.ensureVisible(find.byKey(ProfilePage.cityFieldKey));
        await tester.tap(find.byKey(ProfilePage.cityFieldKey));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('profile_city_search_field')),
          'Lyon',
        );
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('profile_city_use_custom_tile')));
        await tester.pumpAndSettle();

        // Enable optional geographic radius & coordinates (D7).
        await tester.ensureVisible(find.byKey(ProfilePage.radiusToggleKey));
        await tester.tap(find.byKey(ProfilePage.radiusToggleKey));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.byKey(ProfilePage.latitudeFieldKey));
        await tester.enterText(
          find.byKey(ProfilePage.latitudeFieldKey),
          '45.7640',
        );
        await tester.enterText(
          find.byKey(ProfilePage.longitudeFieldKey),
          '4.8357',
        );

        // Select BOTH mode.
        await tester.ensureVisible(find.byKey(ProfilePage.modeBothKey));
        await tester.tap(find.byKey(ProfilePage.modeBothKey));
        await tester.pump();

        // Select 3 intentions and verify a 4th tap is ignored (max 3).
        for (final key in const <String>[
          'serious_relationship',
          'marriage',
          'lasting_friendship',
          'shared_values',
        ]) {
          final finder = find.byKey(Key('profile_intention_$key'));
          await tester.ensureVisible(finder);
          await tester.tap(finder);
          await tester.pump();
        }
        expect(find.text('3 / 3 sélectionné(s)'), findsOneWidget);

        // Select 5 values and verify a 6th tap is ignored (max 5).
        for (final key in const <String>[
          'honesty',
          'kindness',
          'family',
          'faith',
          'respect',
          'curiosity',
        ]) {
          final finder = find.byKey(Key('profile_value_$key'));
          await tester.ensureVisible(finder);
          await tester.tap(finder);
          await tester.pump();
        }
        expect(find.text('5 / 5 sélectionné(s)'), findsOneWidget);

        await tester.ensureVisible(find.byKey(ProfilePage.saveButtonKey));
        await tester.tap(find.byKey(ProfilePage.saveButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.upsertMyProfileCalls, 1);
        final sent = fakeRepo.lastUpsertInput!;
        expect(sent.displayName, 'Sarah');
        expect(sent.countryCode, 'FR');
        expect(sent.searchRadiusKm, 50);
        expect(sent.latitude, 45.764);
        expect(sent.longitude, 4.8357);
        expect(sent.relationshipMode, ProfileRelationshipMode.both);
        expect(sent.faithPreference, ProfileFaithPreference.withoutFaith);
        expect(sent.intentions.length, 3);
        expect(sent.values.length, 5);
        expect(find.text('DISCOVERY_TARGET'), findsOneWidget);
      },
    );

    testWidgets(
      'opens explicit SENSITIVE_DATA_FAITH_AND_VALUES modal when activating WITH_FAITH and handles decline/accept',
      (WidgetTester tester) async {
        final fakeRepo = FakeProfileRepository()
          ..myProfileResult = UserProfile(
            userId: '11111111-1111-4111-8111-111111111111',
            displayName: 'Sarah',
            countryCode: 'FR',
            hasCoordinates: false,
            age: 29,
            gender: ProfileGender.woman,
            seekingGenders: const <ProfileGender>[ProfileGender.man],
            relationshipMode: ProfileRelationshipMode.dating,
            faithPreference: ProfileFaithPreference.withoutFaith,
            intentions: const <String>['serious_relationship'],
            values: const <String>['honesty'],
            ageRangeMin: 24,
            ageRangeMax: 34,
            isDiscoverable: true,
            updatedAt: DateTime.utc(2026, 11, 28, 10),
          );

        final container = ProviderContainer(
          overrides: <Override>[
            profileRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Mon profil'), findsOneWidget);

        // Tap WITH_FAITH without consent -> modal appears.
        await tester.ensureVisible(find.byKey(ProfilePage.faithWithKey));
        await tester.tap(find.byKey(ProfilePage.faithWithKey));
        await tester.pumpAndSettle();

        expect(
          find.text('Consentement explicite — Questions de foi'),
          findsOneWidget,
        );

        // Decline -> stays WITHOUT_FAITH and no consent recorded.
        await tester.tap(find.byKey(faithConsentDeclineButtonKey));
        await tester.pumpAndSettle();
        expect(fakeRepo.recordConsentCalls, 0);
        expect(
          container.read(profileNotifierProvider).hasFaithConsent,
          isFalse,
        );

        // Tap WITH_FAITH again and accept -> records consent & allows saving WITH_FAITH.
        await tester.tap(find.byKey(ProfilePage.faithWithKey));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(faithConsentAcceptButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.recordConsentCalls, 1);
        expect(
          fakeRepo.lastConsentInput?.consentType,
          ProfileConsentType.sensitiveDataFaithAndValues,
        );
        expect(fakeRepo.lastConsentInput?.granted, isTrue);
        expect(
          container.read(profileNotifierProvider).hasFaithConsent,
          isTrue,
        );

        await tester.ensureVisible(find.byKey(ProfilePage.saveButtonKey));
        await tester.tap(find.byKey(ProfilePage.saveButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.upsertMyProfileCalls, 1);
        expect(
          fakeRepo.lastUpsertInput?.faithPreference,
          ProfileFaithPreference.withFaith,
        );
        expect(find.text('Votre profil a bien été enregistré.'), findsOneWidget);
      },
    );

    testWidgets(
      'displays retry view when initial profile loading fails',
      (WidgetTester tester) async {
        final fakeRepo = FakeProfileRepository()
          ..nextError = const AppFailure.network(detail: 'offline');
        final container = ProviderContainer(
          overrides: <Override>[
            profileRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        expect(
          find.text('Impossible de charger votre profil'),
          findsOneWidget,
        );
        expect(find.byKey(ProfilePage.retryButtonKey), findsOneWidget);

        fakeRepo.nextError = null;
        await tester.tap(find.byKey(ProfilePage.retryButtonKey));
        await tester.pumpAndSettle();

        expect(find.text('Mon profil'), findsOneWidget);
      },
    );
  });

  group('ConsentsPage RGPD & faith revocation (R3 & R4)', () {
    testWidgets(
      'lists all consents, grants faith consent via modal, revokes with full-access notice, and toggles AI consent',
      (WidgetTester tester) async {
        final fakeRepo = FakeProfileRepository()
          ..myProfileResult = UserProfile(
            userId: '11111111-1111-4111-8111-111111111111',
            displayName: 'Sarah',
            countryCode: 'FR',
            hasCoordinates: false,
            age: 29,
            gender: ProfileGender.woman,
            seekingGenders: const <ProfileGender>[],
            relationshipMode: ProfileRelationshipMode.dating,
            faithPreference: ProfileFaithPreference.withoutFaith,
            intentions: const <String>['serious_relationship'],
            values: const <String>['honesty'],
            ageRangeMin: 24,
            ageRangeMax: 34,
            isDiscoverable: true,
            updatedAt: DateTime.utc(2026, 11, 28, 10),
          )
          ..consentsResult = <UserConsent>[
            UserConsent(
              consentType: ProfileConsentType.termsOfService,
              policyVersion: '2026-11',
              granted: true,
              grantedAt: DateTime.utc(2026, 11, 28, 9),
            ),
            UserConsent(
              consentType: ProfileConsentType.privacyPolicy,
              policyVersion: '2026-11',
              granted: true,
              grantedAt: DateTime.utc(2026, 11, 28, 9),
            ),
            UserConsent(
              consentType: ProfileConsentType.ageDeclaration18Plus,
              policyVersion: '2026-11',
              granted: true,
              grantedAt: DateTime.utc(2026, 11, 28, 9),
            ),
            UserConsent(
              consentType: ProfileConsentType.sensitiveDataFaithAndValues,
              policyVersion: '2026-11',
              granted: false,
              grantedAt: DateTime.utc(2026, 11, 28, 9),
              revokedAt: DateTime.utc(2026, 11, 28, 9, 30),
            ),
          ];

        final container = ProviderContainer(
          overrides: <Override>[
            profileRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.consents,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Consentements RGPD'), findsOneWidget);
        expect(
          find.byKey(
            ConsentsPage.cardKey(
              ProfileConsentType.sensitiveDataFaithAndValues,
            ),
          ),
          findsOneWidget,
        );
        for (final mandatoryType in const <ProfileConsentType>[
          ProfileConsentType.termsOfService,
          ProfileConsentType.privacyPolicy,
          ProfileConsentType.ageDeclaration18Plus,
        ]) {
          final cardFinder = find.byKey(ConsentsPage.cardKey(mandatoryType));
          await tester.scrollUntilVisible(
            cardFinder,
            200,
            scrollable: find.byType(Scrollable).first,
          );
          expect(cardFinder, findsOneWidget);
        }
        expect(
          find.text("Obligatoire pour l'accès au service"),
          findsAtLeastNWidgets(1),
        );

        // Scroll back up to optional consents.
        final faithCard = find.byKey(
          ConsentsPage.cardKey(
            ProfileConsentType.sensitiveDataFaithAndValues,
          ),
        );
        await tester.scrollUntilVisible(
          faithCard,
          -200,
          scrollable: find.byType(Scrollable).first,
        );
        final faithBtn = find.byKey(
          ConsentsPage.toggleButtonKey(
            ProfileConsentType.sensitiveDataFaithAndValues,
          ),
        );
        await tester.ensureVisible(faithBtn);
        await tester.pumpAndSettle();
        await tester.tap(faithBtn);
        await tester.pumpAndSettle();
        expect(
          find.text('Consentement explicite — Questions de foi'),
          findsOneWidget,
        );
        await tester.tap(find.byKey(faithConsentAcceptButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text(
            'Votre consentement pour les questions de foi a été enregistré.',
          ),
          findsOneWidget,
        );
        expect(
          container.read(profileNotifierProvider).hasFaithConsent,
          isTrue,
        );

        // Revoke faith consent -> opens clear R3 notice dialog -> confirm.
        await tester.tap(faithBtn);
        await tester.pumpAndSettle();
        expect(find.text('Révoquer le consentement foi ?'), findsOneWidget);
        expect(
          find.textContaining('accès complet à toutes les suggestions'),
          findsOneWidget,
        );
        await tester.tap(find.byKey(faithConsentRevokeConfirmButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text(
            "Consentement révoqué : votre profil est repassé en mode sans foi. Votre accès reste total à l'ensemble de OANYEH.",
          ),
          findsOneWidget,
        );
        expect(
          container.read(profileNotifierProvider).hasFaithConsent,
          isFalse,
        );

        // Toggle AI summary consent.
        final aiBtn = find.byKey(
          ConsentsPage.toggleButtonKey(ProfileConsentType.aiSummaryProcessing),
        );
        await tester.ensureVisible(aiBtn);
        await tester.tap(aiBtn);
        await tester.pumpAndSettle();

        expect(
          find.text('Votre choix de consentement a bien été mis à jour.'),
          findsOneWidget,
        );
        expect(
          container.read(profileNotifierProvider).hasAiSummaryConsent,
          isTrue,
        );
      },
    );
  });

  group('Phase 3 regression checks', () {
    testWidgets(
      'hydrates ProfilePage after ConsentsPage refreshConsents and on subsequent profile reload',
      (WidgetTester tester) async {
        final fakeRepo = FakeProfileRepository()
          ..myProfileResult = UserProfile(
            userId: 'user-david',
            displayName: 'David',
            city: 'Marseille',
            countryCode: 'FR',
            hasCoordinates: false,
            age: 31,
            gender: ProfileGender.man,
            seekingGenders: const <ProfileGender>[ProfileGender.woman],
            relationshipMode: ProfileRelationshipMode.dating,
            faithPreference: ProfileFaithPreference.withoutFaith,
            intentions: const <String>['serious_relationship'],
            values: const <String>['honesty'],
            ageRangeMin: 24,
            ageRangeMax: 36,
            isDiscoverable: true,
            updatedAt: DateTime.utc(2026, 11, 28, 10),
          );
        final container = ProviderContainer(
          overrides: <Override>[
            profileRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        // Open ConsentsPage first -> calls refreshConsents() while referenceData == null.
        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.consents,
          ),
        );
        await tester.pumpAndSettle();
        expect(
          container.read(profileNotifierProvider).status,
          ProfileLoadStatus.initial,
        );

        // Mount ProfilePage -> must wait for loadInitial() and hydrate 'David' / 'Marseille'.
        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(TextFormField, 'David'), findsOneWidget);
        expect(find.widgetWithText(TextFormField, 'Marseille'), findsOneWidget);

        // Switch account in the same container and remount ProfilePage.
        fakeRepo.myProfileResult = UserProfile(
          userId: 'user-claire',
          displayName: 'Claire',
          city: 'Nantes',
          countryCode: 'FR',
          hasCoordinates: false,
          age: 28,
          gender: ProfileGender.woman,
          seekingGenders: const <ProfileGender>[ProfileGender.man],
          relationshipMode: ProfileRelationshipMode.friendship,
          faithPreference: ProfileFaithPreference.withoutFaith,
          intentions: const <String>['lasting_friendship'],
          values: const <String>['kindness'],
          ageRangeMin: 22,
          ageRangeMax: 34,
          isDiscoverable: true,
          updatedAt: DateTime.utc(2026, 11, 28, 11),
        );
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        expect(find.widgetWithText(TextFormField, 'Claire'), findsOneWidget);
        expect(find.widgetWithText(TextFormField, 'Nantes'), findsOneWidget);
      },
    );

    testWidgets(
      'syncs _faithPreference to WITHOUT_FAITH when faith consent is revoked from ConsentsPage and rejects NaN/Infinity coordinates',
      (WidgetTester tester) async {
        final fakeRepo = FakeProfileRepository()
          ..myProfileResult = UserProfile(
            userId: 'user-sarah',
            displayName: 'Sarah',
            countryCode: 'FR',
            hasCoordinates: false,
            age: 29,
            gender: ProfileGender.woman,
            seekingGenders: const <ProfileGender>[ProfileGender.man],
            relationshipMode: ProfileRelationshipMode.dating,
            faithPreference: ProfileFaithPreference.withoutFaith,
            intentions: const <String>['serious_relationship'],
            values: const <String>['honesty'],
            ageRangeMin: 24,
            ageRangeMax: 34,
            isDiscoverable: true,
            updatedAt: DateTime.utc(2026, 11, 28, 10),
          );
        final container = ProviderContainer(
          overrides: <Override>[
            profileRepositoryProvider.overrideWithValue(fakeRepo),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(
          _buildTestRouterApp(
            container: container,
            initialLocation: AppRoutes.profile,
          ),
        );
        await tester.pumpAndSettle();

        // Activate WITH_FAITH locally via modal (profile on server is still WITHOUT_FAITH).
        await tester.ensureVisible(find.byKey(ProfilePage.faithWithKey));
        await tester.tap(find.byKey(ProfilePage.faithWithKey));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(faithConsentAcceptButtonKey));
        await tester.pumpAndSettle();
        expect(
          container.read(profileNotifierProvider).hasFaithConsent,
          isTrue,
        );

        // Navigate to ConsentsPage and revoke faith consent.
        await tester.ensureVisible(
          find.byKey(ProfilePage.manageConsentsButtonKey),
        );
        await tester.tap(find.byKey(ProfilePage.manageConsentsButtonKey));
        await tester.pumpAndSettle();

        final faithBtn = find.byKey(
          ConsentsPage.toggleButtonKey(
            ProfileConsentType.sensitiveDataFaithAndValues,
          ),
        );
        await tester.tap(faithBtn);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(faithConsentRevokeConfirmButtonKey));
        await tester.pumpAndSettle();

        // Return to ProfilePage and verify saving sends WITHOUT_FAITH.
        await tester.tap(find.byTooltip('Retour'));
        await tester.pumpAndSettle();

        await tester.ensureVisible(find.byKey(ProfilePage.saveButtonKey));
        await tester.tap(find.byKey(ProfilePage.saveButtonKey));
        await tester.pumpAndSettle();
        expect(fakeRepo.upsertMyProfileCalls, 1);
        expect(
          fakeRepo.lastUpsertInput?.faithPreference,
          ProfileFaithPreference.withoutFaith,
        );

        // Verify NaN / Infinity coordinates are rejected by form validators.
        await tester.ensureVisible(find.byKey(ProfilePage.radiusToggleKey));
        await tester.tap(find.byKey(ProfilePage.radiusToggleKey));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.byKey(ProfilePage.latitudeFieldKey));
        await tester.enterText(
          find.byKey(ProfilePage.latitudeFieldKey),
          'NaN',
        );
        await tester.enterText(
          find.byKey(ProfilePage.longitudeFieldKey),
          'Infinity',
        );
        await tester.ensureVisible(find.byKey(ProfilePage.saveButtonKey));
        await tester.tap(find.byKey(ProfilePage.saveButtonKey));
        await tester.pumpAndSettle();

        expect(
          find.text('La latitude doit être comprise entre -90 et 90.'),
          findsOneWidget,
        );
        expect(
          find.text('La longitude doit être comprise entre -180 et 180.'),
          findsOneWidget,
        );
        expect(fakeRepo.upsertMyProfileCalls, 1);
      },
    );

    testWidgets(
      'displays only Femme/Homme and supports interactive Country & City pickers',
      (WidgetTester tester) async {
        final fakeRepo = FakeProfileRepository();
        final fakeLocationLookup = _FakeLocationLookupService(
          results: const <CitySuggestion>[
            CitySuggestion(
              name: 'Abidjan',
              countryCode: 'CI',
              region: 'Lagunes',
              latitude: 5.3599,
              longitude: -4.0083,
            ),
          ],
        );
        final container = ProviderContainer(
          overrides: [
            profileRepositoryProvider.overrideWithValue(fakeRepo),
            locationLookupServiceProvider.overrideWithValue(fakeLocationLookup),
          ],
        );
        addTearDown(container.dispose);

        await tester.pumpWidget(_buildTestRouterApp(container: container));
        await tester.pumpAndSettle();

        // Only Femme & Homme should be selectable.
        expect(find.text('Femme'), findsWidgets);
        expect(find.text('Homme'), findsWidgets);
        expect(find.text('Non-binaire'), findsNothing);
        expect(find.text('Je préfère ne pas répondre'), findsNothing);

        // Open Country Picker and choose Côte d'Ivoire (CI).
        await tester.ensureVisible(find.byKey(ProfilePage.countryCodeFieldKey));
        await tester.tap(find.byKey(ProfilePage.countryCodeFieldKey));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('profile_country_search_field')),
          'Ivoire',
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text("Côte d'Ivoire"));
        await tester.pumpAndSettle();

        // Open City Picker, search Abidjan via API, and select it.
        await tester.ensureVisible(find.byKey(ProfilePage.cityFieldKey));
        await tester.tap(find.byKey(ProfilePage.cityFieldKey));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byKey(const Key('profile_city_search_field')),
          'Abidjan',
        );
        await tester.pump(const Duration(milliseconds: 350));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Lagunes'));
        await tester.pumpAndSettle();

        // Fill required fields & save.
        await tester.ensureVisible(find.byKey(ProfilePage.displayNameFieldKey));
        await tester.enterText(
          find.byKey(ProfilePage.displayNameFieldKey),
          'Ezeckiel',
        );
        final intentionChip = find.byKey(
          const Key('profile_intention_serious_relationship'),
        );
        await tester.ensureVisible(intentionChip);
        await tester.tap(intentionChip);
        final valueChip = find.byKey(const Key('profile_value_honesty'));
        await tester.ensureVisible(valueChip);
        await tester.tap(valueChip);

        await tester.ensureVisible(find.byKey(ProfilePage.saveButtonKey));
        await tester.tap(find.byKey(ProfilePage.saveButtonKey));
        await tester.pumpAndSettle();

        expect(fakeRepo.lastUpsertInput?.countryCode, 'CI');
        expect(fakeRepo.lastUpsertInput?.city, 'Abidjan');
      },
    );
  });
}

class _FakeLocationLookupService implements LocationLookupService {
  const _FakeLocationLookupService({required this.results});

  final List<CitySuggestion> results;

  @override
  Future<List<CitySuggestion>> searchCities({
    required String query,
    required String countryCode,
  }) async {
    return results
        .where(
          (CitySuggestion c) =>
              c.countryCode == countryCode &&
              c.name.toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }
}
