import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oanyeh/app/app.dart';
import 'package:oanyeh/app/router/app_router.dart';
import 'package:oanyeh/app/router/app_routes.dart';
import 'package:oanyeh/core/theme/oanyeh_colors.dart';
import 'package:oanyeh/core/theme/oanyeh_theme.dart';
import 'package:oanyeh/core/widgets/intertwined_rings.dart';

void main() {
  group('OanyehTheme & OanyehApp smoke', () {
    test('exposes exact frozen palette colors', () {
      expect(OanyehColors.rubis, const Color(0xFF9B111E));
      expect(OanyehColors.bordeaux, const Color(0xFF800020));
      expect(OanyehColors.nuit, const Color(0xFF3B0A14));
      expect(OanyehColors.creme, const Color(0xFFF7EEE6));
      expect(OanyehColors.orDoux, const Color(0xFFD8B16A));
      expect(OanyehColors.rose, const Color(0xFFE9C9C4));

      final lightTheme = OanyehTheme.light;
      expect(lightTheme.colorScheme.primary, OanyehColors.rubis);
      expect(lightTheme.colorScheme.primaryContainer, OanyehColors.bordeaux);
      expect(lightTheme.colorScheme.secondary, OanyehColors.orDoux);
      expect(lightTheme.scaffoldBackgroundColor, OanyehColors.creme);

      final darkTheme = OanyehTheme.dark;
      expect(darkTheme.scaffoldBackgroundColor, OanyehColors.nuit);
      expect(darkTheme.colorScheme.primary, OanyehColors.creme);
    });

    testWidgets(
      'renders OanyehApp with French l10n, theme, and auth guard redirects',
      (WidgetTester tester) async {
        final container = ProviderContainer();
        addTearDown(container.dispose);

        await tester.pumpWidget(
          UncontrolledProviderScope(
            container: container,
            child: const OanyehApp(),
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));

        expect(find.text('OANYEH'), findsOneWidget);
        expect(find.text("L'intimité avant l'image"), findsOneWidget);
        expect(find.byType(IntertwinedRings), findsOneWidget);

        // Unauthenticated navigation to protected route redirects to /login.
        final router = container.read(appRouterProvider);
        router.go(AppRoutes.discovery);
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          AppRoutes.login,
        );

        // Authenticated navigation allows protected route /discovery.
        container.read(authSessionProvider.notifier).setAuthenticated(true);
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          AppRoutes.discovery,
        );

        // Authenticated visit to welcome ('/') redirects automatically to /discovery.
        router.go(AppRoutes.welcome);
        await tester.pump(const Duration(milliseconds: 100));
        expect(
          router.routerDelegate.currentConfiguration.uri.path,
          AppRoutes.discovery,
        );

        // Unmount widget tree before test end so repeating animation timers dispose cleanly.
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pump(const Duration(seconds: 1));
      },
    );
  });
}
