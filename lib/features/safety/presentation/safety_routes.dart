import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../domain/entities/safety_enums.dart';
import 'pages/blocked_users_page.dart';
import 'pages/delete_account_page.dart';
import 'pages/report_page.dart';
import 'pages/safety_page.dart';

/// Safety & RGPD feature routes consumed by `app_router.dart`.
final List<RouteBase> safetyRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.safety,
    builder: (BuildContext context, GoRouterState state) => const SafetyPage(),
  ),
  GoRoute(
    path: AppRoutes.blockedUsers,
    builder: (BuildContext context, GoRouterState state) =>
        const BlockedUsersPage(),
  ),
  GoRoute(
    path: AppRoutes.report,
    builder: (BuildContext context, GoRouterState state) {
      final extra = state.extra;
      ReportTargetArgs? target;
      if (extra is ReportTargetArgs) {
        target = extra;
      } else {
        final queryUserId = state.uri.queryParameters['reportedUserId'];
        final queryContext = state.uri.queryParameters['contextType'];
        final queryContextId = state.uri.queryParameters['contextId'];
        final queryDisplayName = state.uri.queryParameters['displayName'];
        if (queryUserId != null ||
            queryContext != null ||
            queryContextId != null ||
            queryDisplayName != null) {
          target = ReportTargetArgs(
            reportedUserId: queryUserId,
            reportedDisplayName: queryDisplayName,
            contextType: ReportContextTypeOption.fromWireName(queryContext),
            contextId: queryContextId,
          );
        }
      }
      return ReportPage(initialTarget: target);
    },
  ),
  GoRoute(
    path: AppRoutes.deleteAccount,
    builder: (BuildContext context, GoRouterState state) =>
        const DeleteAccountPage(),
  ),
];
