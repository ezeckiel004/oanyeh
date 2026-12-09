import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import 'pages/chat_thread_page.dart';
import 'pages/conversations_page.dart';

/// Chat feature routes consumed by `app_router.dart` (F6).
final List<RouteBase> chatRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutes.conversations,
    builder: (BuildContext context, GoRouterState state) =>
        const ConversationsPage(),
  ),
  GoRoute(
    path: AppRoutes.chatThread,
    builder: (BuildContext context, GoRouterState state) {
      final conversationId = state.pathParameters['conversationId'] ?? '';
      return ChatThreadPage(conversationId: conversationId);
    },
  ),
];
