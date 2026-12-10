import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/oanyeh_theme.dart';
import '../features/auth/presentation/providers/auth_notifier.dart';
import '../l10n/app_localizations.dart';
import 'router/app_router.dart';

/// Root OANYEH application widget configured with French l10n, theme, and router.
class OanyehApp extends ConsumerStatefulWidget {
  const OanyehApp({super.key});

  @override
  ConsumerState<OanyehApp> createState() => _OanyehAppState();
}

class _OanyehAppState extends ConsumerState<OanyehApp> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (!mounted) {
        return;
      }
      ref.read(authNotifierProvider.notifier).restoreSession();
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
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
