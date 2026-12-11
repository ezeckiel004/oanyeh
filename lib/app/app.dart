import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/notifications/push_notification_payload.dart';
import '../core/notifications/push_notification_providers.dart';
import '../core/theme/oanyeh_colors.dart';
import '../core/theme/oanyeh_theme.dart';
import '../features/auth/presentation/providers/auth_notifier.dart';
import '../l10n/app_localizations.dart';
import 'router/app_router.dart';

/// Root OANYEH application widget configured with French l10n, theme, push notifications, and router.
class OanyehApp extends ConsumerStatefulWidget {
  const OanyehApp({super.key});

  @override
  ConsumerState<OanyehApp> createState() => _OanyehAppState();
}

class _OanyehAppState extends ConsumerState<OanyehApp> {
  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  StreamSubscription<PushNotificationMessage>? _foregroundPushSub;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (!mounted) {
        return;
      }
      final pushService = ref.read(pushNotificationServiceProvider);
      _foregroundPushSub = pushService.foregroundMessages.listen(
        _showForegroundNotificationBanner,
      );
      if (ref.read(authSessionProvider)) {
        unawaited(
          pushService.syncAuthenticatedSession(
            onNavigate: (String route) {
              ref.read(appRouterProvider).go(route);
            },
          ),
        );
      }
      ref.read(authNotifierProvider.notifier).restoreSession();
    });
  }

  @override
  void dispose() {
    unawaited(_foregroundPushSub?.cancel());
    super.dispose();
  }

  void _showForegroundNotificationBanner(PushNotificationMessage message) {
    final messenger = _scaffoldMessengerKey.currentState;
    final messengerContext = _scaffoldMessengerKey.currentContext;
    if (messenger == null || messengerContext == null || !mounted) {
      return;
    }
    final openLabel = Localizations.of<AppLocalizations>(
          messengerContext,
          AppLocalizations,
        )?.notificationOpenAction ??
        'Ouvrir';
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        backgroundColor: OanyehColors.nuit,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              message.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: OanyehColors.orDoux,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (message.body.isNotEmpty) ...<Widget>[
              const SizedBox(height: 2),
              Text(
                message.body,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: OanyehColors.creme),
              ),
            ],
          ],
        ),
        action: message.route != null
            ? SnackBarAction(
                label: openLabel,
                textColor: OanyehColors.orDoux,
                onPressed: () {
                  ref.read(appRouterProvider).go(message.route!);
                },
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);

    ref.listen<bool>(authSessionProvider, (bool? prev, bool next) {
      if (next && prev != true) {
        unawaited(
          ref.read(pushNotificationServiceProvider).syncAuthenticatedSession(
            onNavigate: (String route) {
              ref.read(appRouterProvider).go(route);
            },
          ),
        );
      }
    });

    return MaterialApp.router(
      scaffoldMessengerKey: _scaffoldMessengerKey,
      onGenerateTitle: (BuildContext context) =>
          AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: OanyehTheme.light,
      darkTheme: OanyehTheme.dark,
      themeMode: ThemeMode.light,
      locale: const Locale('fr'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: router,
    );
  }
}
