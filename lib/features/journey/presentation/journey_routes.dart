import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import 'pages/journey_page.dart';

/// Journey feature routes consumed by `app_router.dart` (F4).
final List<RouteBase> journeyRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.journey,
    builder: (BuildContext context, GoRouterState state) {
      final journeyId = state.pathParameters['journeyId'] ?? '';
      return JourneyPage(journeyId: journeyId);
    },
  ),
  GoRoute(
    path: AppRoutes.journeyTier,
    builder: (BuildContext context, GoRouterState state) {
      final journeyId = state.pathParameters['journeyId'] ?? '';
      final tierNumber = int.tryParse(state.pathParameters['tierNumber'] ?? '');
      return JourneyPage(
        journeyId: journeyId,
        initialTierNumber: tierNumber,
      );
    },
  ),
];
