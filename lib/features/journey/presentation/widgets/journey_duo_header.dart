import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/journey_entities.dart';
import '../../domain/entities/journey_enums.dart';

/// Top navigation bar and duo avatars header faithful to OANYEH Screen 2.
class JourneyDuoHeader extends StatelessWidget {
  const JourneyDuoHeader({
    required this.partner,
    required this.tierNumber,
    required this.totalTiers,
    required this.mode,
    required this.faithMode,
    required this.onBack,
    this.myIdentity,
    super.key,
  });

  final JourneyPartnerSummary partner;
  final JourneyMyIdentity? myIdentity;
  final int tierNumber;
  final int totalTiers;
  final JourneyMode mode;
  final JourneyFaithMode faithMode;
  final VoidCallback onBack;

  static const Key backButtonKey = Key('journey_back_button');
  static const Key tierCounterKey = Key('journey_tier_counter');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final trimmedMyName = myIdentity?.displayName.trim() ?? '';
    final myName = trimmedMyName.isNotEmpty
        ? trimmedMyName
        : l10n.journeyMySelfFallbackName;
    final myInitial = trimmedMyName.isNotEmpty
        ? myIdentity!.initials
        : (myName.isNotEmpty ? myName.substring(0, 1).toUpperCase() : 'V');

    final modeLabel = switch (mode) {
      JourneyMode.dating => l10n.journeyModeDatingLabel,
      JourneyMode.friendship => l10n.journeyModeFriendshipLabel,
      JourneyMode.unknown => null,
    };
    final faithLabel = switch (faithMode) {
      JourneyFaithMode.withFaith => l10n.journeyFaithWithLabel,
      JourneyFaithMode.withoutFaith => l10n.journeyFaithWithoutLabel,
      JourneyFaithMode.unknown => null,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            InkWell(
              key: backButtonKey,
              onTap: onBack,
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Icon(
                      Icons.chevron_left_rounded,
                      size: 20,
                      color: OanyehColors.bordeaux,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      l10n.commonBack,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: OanyehColors.bordeaux,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Text(
              l10n.journeyTierCounter(tierNumber, totalTiers),
              key: tierCounterKey,
              style: theme.textTheme.titleSmall?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: <Widget>[
            SizedBox(
              width: 66,
              height: 40,
              child: Stack(
                children: <Widget>[
                  Positioned(
                    left: 0,
                    top: 1,
                    child: _DuoAvatarCircle(
                      initial: myInitial,
                      backgroundColor: OanyehColors.bordeaux,
                      foregroundColor: OanyehColors.creme,
                    ),
                  ),
                  Positioned(
                    left: 26,
                    top: 1,
                    child: _DuoAvatarCircle(
                      initial: partner.initials,
                      backgroundColor: OanyehColors.orDoux,
                      foregroundColor: OanyehColors.nuit,
                      borderColor: OanyehColors.creme,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    l10n.journeyDuoNames(myName, partner.displayName),
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: OanyehColors.nuit,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (modeLabel != null || faithLabel != null) ...<Widget>[
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: <Widget>[
                        if (modeLabel != null) _MetaPill(label: modeLabel),
                        if (faithLabel != null) _MetaPill(label: faithLabel),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _DuoAvatarCircle extends StatelessWidget {
  const _DuoAvatarCircle({
    required this.initial,
    required this.backgroundColor,
    required this.foregroundColor,
    this.borderColor,
  });

  final String initial;
  final Color backgroundColor;
  final Color foregroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 2)
            : null,
      ),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: foregroundColor,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: OanyehColors.rose.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: OanyehColors.nuit.withValues(alpha: 0.85),
              letterSpacing: 0.2,
            ),
      ),
    );
  }
}
