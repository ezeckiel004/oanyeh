import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import 'pages/discovery_page.dart';
import 'pages/matches_page.dart';

/// Discovery & active matches routes consumed by `app_router.dart`.
final List<RouteBase> discoveryRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.discovery,
    builder: (BuildContext context, GoRouterState state) =>
        const DiscoveryPage(),
  ),
  GoRoute(
    path: AppRoutes.matches,
    builder: (BuildContext context, GoRouterState state) =>
        const MatchesPage(),
  ),
];
