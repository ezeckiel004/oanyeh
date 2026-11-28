import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/intertwined_rings.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/match_entities.dart';

/// Animated mutual match celebration modal featuring [IntertwinedRings] and
/// direct navigation to the duo's journey (F4) or real-time chat (F6).
class MutualMatchModal extends StatelessWidget {
  const MutualMatchModal({
    required this.celebration,
    required this.onStartJourney,
    required this.onOpenChat,
    required this.onContinueDiscovery,
    this.animateRings = true,
    super.key,
  });

  final MutualMatchCelebration celebration;
  final VoidCallback onStartJourney;
  final VoidCallback onOpenChat;
  final VoidCallback onContinueDiscovery;
  final bool animateRings;

  static const Key modalKey = Key('discovery_mutual_match_modal');
  static const Key startJourneyButtonKey =
      Key('discovery_mutual_match_start_journey');
  static const Key openChatButtonKey = Key('discovery_mutual_match_open_chat');
  static const Key continueButtonKey = Key('discovery_mutual_match_continue');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final modeLabel = celebration.mode == DiscoveryMatchMode.friendship
        ? l10n.discoveryModeFriendship
        : l10n.discoveryModeDating;

    return Dialog(
      key: modalKey,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 22),
        decoration: BoxDecoration(
          gradient: OanyehColors.immersiveGradient,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: OanyehColors.orDoux, width: 1.4),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: OanyehColors.orDoux.withValues(alpha: 0.25),
              blurRadius: 28,
              spreadRadius: 2,
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                l10n.discoveryMutualMatchBadge,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: OanyehColors.orDoux,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 18),
              IntertwinedRings(
                size: 124,
                animate: animateRings,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.discoveryMutualMatchTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.displaySmall?.copyWith(
                  color: OanyehColors.creme,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.nuit.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: OanyehColors.orDoux.withValues(alpha: 0.75),
                  ),
                ),
                child: Text(
                  l10n.discoveryMutualMatchModeLabel(modeLabel),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: OanyehColors.orDoux,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                l10n.discoveryMutualMatchBody(celebration.partner.displayName),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: OanyehColors.rose,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              OanyehButton(
                key: startJourneyButtonKey,
                label: l10n.discoveryMutualMatchStartJourney,
                variant: OanyehButtonVariant.inverted,
                icon: const Icon(Icons.route_rounded, size: 18),
                onPressed: onStartJourney,
              ),
              const SizedBox(height: 10),
              OanyehButton(
                key: openChatButtonKey,
                label: l10n.discoveryMutualMatchOpenChat,
                variant: OanyehButtonVariant.outlined,
                icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                onPressed: onOpenChat,
              ),
              const SizedBox(height: 8),
              TextButton(
                key: continueButtonKey,
                onPressed: onContinueDiscovery,
                style: TextButton.styleFrom(
                  foregroundColor: OanyehColors.rose,
                ),
                child: Text(l10n.discoveryMutualMatchContinue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
