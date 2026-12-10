import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/oanyeh_colors.dart';
import '../../core/widgets/intertwined_rings.dart';
import '../../features/auth/presentation/auth_routes.dart';
import '../../features/chat/presentation/chat_routes.dart';
import '../../features/discovery/presentation/discovery_routes.dart';
import '../../features/journey/presentation/journey_routes.dart';
import '../../features/profile/presentation/profile_routes.dart';
import '../../features/revelation/presentation/revelation_routes.dart';
import '../../features/safety/presentation/safety_routes.dart';
import '../../l10n/app_localizations.dart';
import 'app_routes.dart';

/// Auth session state consumed by [appRouterProvider] for navigation guards.
class AuthSessionNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void setAuthenticated(bool value) {
    state = value;
  }
}

final authSessionProvider = NotifierProvider<AuthSessionNotifier, bool>(
  AuthSessionNotifier.new,
);

/// Bridges Riverpod auth state updates to [GoRouter.refreshListenable].
class _AuthRefreshNotifier extends ChangeNotifier {
  void refresh() => notifyListeners();
}

final appRouterProvider = Provider<GoRouter>((Ref ref) {
  final refreshNotifier = _AuthRefreshNotifier();
  ref.listen<bool>(authSessionProvider, (_, _) => refreshNotifier.refresh());
  ref.onDispose(refreshNotifier.dispose);

  final featureRoutes = <RouteBase>[
    ...authRoutes,
    ...profileRoutes,
    ...discoveryRoutes,
    ...journeyRoutes,
    ...revelationRoutes,
    ...chatRoutes,
    ...safetyRoutes,
  ];

  final router = GoRouter(
    initialLocation: AppRoutes.welcome,
    refreshListenable: refreshNotifier,
    redirect: (BuildContext context, GoRouterState state) {
      final isAuthenticated = ref.read(authSessionProvider);
      final location = state.matchedLocation;
      final isPublic = AppRoutes.publicPaths.contains(location);

      if (!isAuthenticated && !isPublic) {
        return AppRoutes.login;
      }
      if (isAuthenticated &&
          (location == AppRoutes.welcome ||
              location == AppRoutes.login ||
              location == AppRoutes.register ||
              location == AppRoutes.verifyEmail)) {
        return AppRoutes.discovery;
      }
      return null;
    },
    routes: <RouteBase>[
      ...featureRoutes,
      ..._fallbackStubRoutes(featureRoutes),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});

List<RouteBase> _fallbackStubRoutes(List<RouteBase> existingRoutes) {
  final registeredPaths = existingRoutes
      .whereType<GoRoute>()
      .map((GoRoute route) => route.path)
      .toSet();

  const allPaths = <String>[
    AppRoutes.welcome,
    AppRoutes.login,
    AppRoutes.register,
    AppRoutes.verifyEmail,
    AppRoutes.profileSetup,
    AppRoutes.profile,
    AppRoutes.consents,
    AppRoutes.discovery,
    AppRoutes.matches,
    AppRoutes.journey,
    AppRoutes.journeyTier,
    AppRoutes.revelation,
    AppRoutes.conversations,
    AppRoutes.chatThread,
    AppRoutes.safety,
    AppRoutes.blockedUsers,
    AppRoutes.report,
    AppRoutes.deleteAccount,
  ];

  return allPaths
      .where((String path) => !registeredPaths.contains(path))
      .map<RouteBase>(
        (String path) => GoRoute(
          path: path,
          builder: (BuildContext context, GoRouterState state) =>
              _SoclePlaceholderScreen(routePath: path),
        ),
      )
      .toList();
}

class _SoclePlaceholderScreen extends StatelessWidget {
  const _SoclePlaceholderScreen({required this.routePath});

  final String routePath;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: OanyehColors.immersiveGradient,
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const IntertwinedRings(),
                  const SizedBox(height: 24),
                  Text(
                    l10n.appTitle,
                    style: theme.textTheme.displayMedium?.copyWith(
                      color: OanyehColors.creme,
                      letterSpacing: 3.0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.appTagline,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.rose,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    l10n.commonPlaceholderRouteTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: OanyehColors.orDoux,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.commonPlaceholderRouteBody,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.rose,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    routePath,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: OanyehColors.orDoux.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
