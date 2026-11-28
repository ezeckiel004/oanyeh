import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/theme/oanyeh_typography.dart';
import '../../../../core/widgets/intertwined_rings.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/auth_onboarding_selection.dart';
import '../providers/auth_notifier.dart';
import '../widgets/onboarding_option_pill.dart';

/// Welcome / onboarding screen faithful to Screen 1 of `OANYEH_design.png`.
class WelcomePage extends ConsumerWidget {
  const WelcomePage({this.animateRings = true, super.key});

  final bool animateRings;

  static const Key seriousDatingOptionKey = Key('welcome_option_dating');
  static const Key lastingFriendshipOptionKey = Key('welcome_option_friendship');
  static const Key faithOptionKey = Key('welcome_option_faith');
  static const Key startButtonKey = Key('welcome_start_button');
  static const Key loginButtonKey = Key('welcome_login_button');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final selection = ref.watch(
      authNotifierProvider.select((AuthState s) => s.onboardingSelection),
    );
    final notifier = ref.read(authNotifierProvider.notifier);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: OanyehColors.immersiveGradient,
        ),
        child: Stack(
          children: <Widget>[
            Positioned(
              top: 40,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: <Color>[
                        OanyehColors.rubis.withValues(alpha: 0.45),
                        OanyehColors.orDoux.withValues(alpha: 0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  return SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 20,
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 40,
                      ),
                      child: IntrinsicHeight(
                        child: Column(
                          children: <Widget>[
                            const SizedBox(height: 16),
                            IntertwinedRings(
                              size: 132,
                              animate: animateRings,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              l10n.appTitle,
                              style: theme.textTheme.displayLarge?.copyWith(
                                color: OanyehColors.creme,
                                letterSpacing: 4.5,
                                fontWeight: FontWeight.w700,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              l10n.authWelcomeHeadline,
                              style: OanyehTypography.serif(
                                fontSize: 19,
                                fontWeight: FontWeight.w400,
                                height: 1.35,
                                color: OanyehColors.rose,
                              ).copyWith(fontStyle: FontStyle.italic),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 28),
                            OnboardingOptionPill(
                              key: seriousDatingOptionKey,
                              label: l10n.authWelcomeOptionSeriousDating,
                              selected: selection.relationshipChoice ==
                                  InitialRelationshipChoice.seriousDating,
                              onTap: () => notifier.selectRelationshipChoice(
                                InitialRelationshipChoice.seriousDating,
                              ),
                            ),
                            const SizedBox(height: 12),
                            OnboardingOptionPill(
                              key: lastingFriendshipOptionKey,
                              label: l10n.authWelcomeOptionLastingFriendship,
                              selected: selection.relationshipChoice ==
                                  InitialRelationshipChoice.lastingFriendship,
                              onTap: () => notifier.selectRelationshipChoice(
                                InitialRelationshipChoice.lastingFriendship,
                              ),
                            ),
                            const SizedBox(height: 12),
                            OnboardingOptionPill(
                              key: faithOptionKey,
                              label: l10n.authWelcomeOptionFaithQuestions,
                              selected: selection.faithQuestionsEnabled,
                              accentGoldWhenSelected: true,
                              onTap: notifier.toggleFaithQuestions,
                            ),
                            const Spacer(),
                            const SizedBox(height: 24),
                            OanyehButton(
                              key: startButtonKey,
                              label: l10n.authWelcomeStart,
                              variant: OanyehButtonVariant.inverted,
                              onPressed: () {
                                notifier.clearFeedback();
                                context.push(AppRoutes.register);
                              },
                            ),
                            const SizedBox(height: 12),
                            OanyehButton(
                              key: loginButtonKey,
                              label: l10n.authWelcomeAlreadyHaveAccount,
                              variant: OanyehButtonVariant.outlined,
                              onPressed: () {
                                notifier.clearFeedback();
                                context.push(AppRoutes.login);
                              },
                            ),
                            const SizedBox(height: 14),
                            Text(
                              l10n.appTagline,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: OanyehColors.rose.withValues(alpha: 0.7),
                                letterSpacing: 1.1,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
