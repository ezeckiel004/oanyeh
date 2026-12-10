import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import 'pages/revelation_page.dart';

/// Revelation feature routes consumed by `app_router.dart` (F5).
final List<RouteBase> revelationRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.revelation,
    builder: (BuildContext context, GoRouterState state) {
      final journeyId = state.pathParameters['journeyId'] ?? '';
      final tierNumber =
          int.tryParse(state.pathParameters['tierNumber'] ?? '') ?? 1;
      return RevelationPage(
        journeyId: journeyId,
        tierNumber: tierNumber,
      );
    },
  ),
];
