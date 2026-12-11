import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_reference_labels.dart';
import '../../domain/entities/match_entities.dart';

/// Card presenting one pending incoming interest with Passer / Accepter actions.
class IncomingInterestCard extends StatelessWidget {
  const IncomingInterestCard({
    required this.interest,
    required this.onPass,
    required this.onAccept,
    this.referenceLabels = const DiscoveryReferenceLabels(),
    this.isResponding = false,
    super.key,
  });

  final IncomingInterestItem interest;
  final VoidCallback onPass;
  final VoidCallback onAccept;
  final DiscoveryReferenceLabels referenceLabels;
  final bool isResponding;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final profile = interest.profile;

    final modeLabel = interest.mode == DiscoveryMatchMode.friendship
        ? l10n.discoveryModeFriendship
        : l10n.discoveryModeDating;

    final locationLine = <String>[
      if (profile.city != null && profile.city!.trim().isNotEmpty)
        profile.city!.trim(),
      profile.countryCode.toUpperCase(),
    ].join(', ');

    return Container(
      key: Key('incoming_interest_card_${interest.fromUserId}'),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: OanyehColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: OanyehColors.orDoux, width: 1.6),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: OanyehColors.nuit.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.orDoux.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: OanyehColors.orDoux),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Icon(
                      Icons.auto_awesome_rounded,
                      size: 14,
                      color: OanyehColors.bordeaux,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      l10n.discoveryIncomingInterestBadge,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: OanyehColors.bordeaux,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.bordeaux.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: OanyehColors.bordeaux.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  l10n.discoveryIncomingInterestModeLabel(modeLabel),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: OanyehColors.bordeaux,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: OanyehColors.immersiveGradient,
                  border: Border.all(color: OanyehColors.orDoux, width: 1.5),
                ),
                alignment: Alignment.center,
                child: Text(
                  profile.initials,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: OanyehColors.creme,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${profile.displayName}, ${l10n.discoveryAgeLabel(profile.age)}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: OanyehColors.nuit,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.location_on_outlined,
                          size: 14,
                          color: OanyehColors.bordeaux,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            profile.distanceKm != null
                                ? '$locationLine • ${l10n.discoveryDistanceApprox(profile.distanceKm!)}'
                                : locationLine,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: OanyehColors.nuit.withValues(alpha: 0.74),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (profile.bio != null &&
              profile.bio!.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: OanyehColors.creme,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                profile.bio!.trim(),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: OanyehColors.nuit,
                  height: 1.45,
                ),
              ),
            ),
          ],
          if (profile.values.isNotEmpty) ...<Widget>[
            const SizedBox(height: 12),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: profile.values
                  .take(4)
                  .map(
                    (String val) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: OanyehColors.creme,
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(color: OanyehColors.rose),
                      ),
                      child: Text(
                        referenceLabels.resolveValue(val),
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: OanyehColors.nuit,
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: OutlinedButton(
                  key: Key('incoming_interest_pass_${interest.fromUserId}'),
                  onPressed: isResponding ? null : onPass,
                  child: Text(l10n.discoveryActionPass),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 3,
                child: OanyehButton(
                  key: Key('incoming_interest_accept_${interest.fromUserId}'),
                  label: l10n.discoveryIncomingInterestAcceptAction,
                  isLoading: isResponding,
                  onPressed: isResponding ? null : onAccept,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
