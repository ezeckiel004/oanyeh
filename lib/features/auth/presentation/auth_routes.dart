import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/verify_email_page.dart';
import 'pages/welcome_page.dart';

/// Auth & onboarding routes consumed by `app_router.dart`.
final List<RouteBase> authRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.welcome,
    builder: (BuildContext context, GoRouterState state) => const WelcomePage(),
  ),
  GoRoute(
    path: AppRoutes.register,
    builder: (BuildContext context, GoRouterState state) =>
        const RegisterPage(),
  ),
  GoRoute(
    path: AppRoutes.verifyEmail,
    builder: (BuildContext context, GoRouterState state) {
      final extraEmail = state.extra is String ? state.extra as String : null;
      return VerifyEmailPage(initialEmail: extraEmail);
    },
  ),
  GoRoute(
    path: AppRoutes.login,
    builder: (BuildContext context, GoRouterState state) => const LoginPage(),
  ),
];
