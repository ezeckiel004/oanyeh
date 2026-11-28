import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import 'pages/consents_page.dart';
import 'pages/profile_page.dart';

/// Profile & RGPD consent routes consumed by `app_router.dart`.
final List<RouteBase> profileRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.profileSetup,
    builder: (BuildContext context, GoRouterState state) =>
        const ProfilePage(isSetupMode: true),
  ),
  GoRoute(
    path: AppRoutes.profile,
    builder: (BuildContext context, GoRouterState state) =>
        const ProfilePage(isSetupMode: false),
  ),
  GoRoute(
    path: AppRoutes.consents,
    builder: (BuildContext context, GoRouterState state) =>
        const ConsentsPage(),
  ),
];
