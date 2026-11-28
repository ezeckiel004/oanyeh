import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/intertwined_rings.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';

/// Calm empty state displayed when the user's daily suggestion quota is exhausted
/// ("Lenteur voulue").
class DailyQuotaReachedView extends StatelessWidget {
  const DailyQuotaReachedView({
    required this.dailyLimit,
    required this.onViewMatches,
    this.animateRings = true,
    super.key,
  });

  final int dailyLimit;
  final VoidCallback onViewMatches;
  final bool animateRings;

  static const Key viewKey = Key('discovery_quota_reached_view');
  static const Key viewMatchesButtonKey =
      Key('discovery_quota_reached_matches_button');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      key: viewKey,
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 30, 24, 24),
      decoration: BoxDecoration(
        gradient: OanyehColors.immersiveGradient,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: OanyehColors.orDoux, width: 1.2),
      ),
      child: Column(
        children: <Widget>[
          IntertwinedRings(
            size: 96,
            animate: animateRings,
          ),
          const SizedBox(height: 16),
          Text(
            l10n.discoverySlownessTitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineLarge?.copyWith(
              color: OanyehColors.creme,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.discoverySlownessBody(dailyLimit),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.rose,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.discoverySlownessComeBack,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: OanyehColors.orDoux,
            ),
          ),
          const SizedBox(height: 22),
          OanyehButton(
            key: viewMatchesButtonKey,
            label: l10n.discoverySlownessViewMatches,
            variant: OanyehButtonVariant.inverted,
            icon: const Icon(Icons.favorite_outline_rounded, size: 18),
            onPressed: onViewMatches,
          ),
        ],
      ),
    );
  }
}
