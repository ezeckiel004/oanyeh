import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_policy.dart';

/// Header card showing the explicit daily quota (`remainingQuota / dailyLimit`)
/// and D7 location filter controls (`COUNTRY` default vs optional `RADIUS`).
class DiscoveryQuotaHeader extends StatelessWidget {
  const DiscoveryQuotaHeader({
    required this.remainingQuota,
    required this.dailyLimit,
    required this.locationMode,
    required this.radiusKm,
    required this.onLocationModeChanged,
    required this.onRadiusChanged,
    this.onRadiusChangeEnd,
    this.onConfigureLocationPressed,
    this.isBusy = false,
    super.key,
  });

  final int remainingQuota;
  final int dailyLimit;
  final DiscoveryLocationMode locationMode;
  final int radiusKm;
  final ValueChanged<DiscoveryLocationMode> onLocationModeChanged;
  final ValueChanged<int> onRadiusChanged;
  final ValueChanged<int>? onRadiusChangeEnd;
  final VoidCallback? onConfigureLocationPressed;
  final bool isBusy;

  static const Key quotaCounterKey = Key('discovery_quota_counter');
  static const Key countryModeButtonKey = Key('discovery_location_country');
  static const Key radiusModeButtonKey = Key('discovery_location_radius');
  static const Key radiusSliderKey = Key('discovery_location_radius_slider');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isRadius = locationMode == DiscoveryLocationMode.radius;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: OanyehColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: OanyehColors.rose),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.discoveryQuotaLabel.toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: OanyehColors.bordeaux,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.discoveryQuotaRemainingHelper(remainingQuota),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: OanyehColors.nuit.withValues(alpha: 0.78),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                key: quotaCounterKey,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: remainingQuota > 0
                      ? OanyehColors.bordeaux
                      : OanyehColors.nuit,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: OanyehColors.orDoux, width: 1.2),
                ),
                child: Text(
                  l10n.discoveryQuotaValue(remainingQuota, dailyLimit),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: OanyehColors.creme,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: OanyehColors.rose),
          const SizedBox(height: 12),
          Text(
            l10n.discoveryLocationFilterTitle,
            style: theme.textTheme.titleSmall?.copyWith(
              color: OanyehColors.nuit,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Expanded(
                child: _LocationModePill(
                  key: countryModeButtonKey,
                  label: l10n.discoveryLocationCountryMode,
                  selected: !isRadius,
                  icon: Icons.public_rounded,
                  onTap: isBusy
                      ? null
                      : () => onLocationModeChanged(
                            DiscoveryLocationMode.country,
                          ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _LocationModePill(
                  key: radiusModeButtonKey,
                  label: l10n.discoveryLocationRadiusMode,
                  selected: isRadius,
                  icon: Icons.radar_rounded,
                  onTap: isBusy
                      ? null
                      : () => onLocationModeChanged(
                            DiscoveryLocationMode.radius,
                          ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            isRadius
                ? l10n.discoveryLocationRadiusHint
                : l10n.discoveryLocationCountryHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: OanyehColors.nuit.withValues(alpha: 0.72),
            ),
          ),
          if (isRadius) ...<Widget>[
            const SizedBox(height: 8),
            Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    l10n.discoveryLocationRadiusLabel(radiusKm),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: OanyehColors.bordeaux,
                    ),
                  ),
                ),
                if (onConfigureLocationPressed != null)
                  TextButton(
                    onPressed: onConfigureLocationPressed,
                    style: TextButton.styleFrom(
                      foregroundColor: OanyehColors.bordeaux,
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 28),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: Text(l10n.discoveryConfigureLocationAction),
                  ),
              ],
            ),
            Slider(
              key: radiusSliderKey,
              value: radiusKm
                  .clamp(
                    DiscoveryPolicy.minRadiusKm,
                    DiscoveryPolicy.maxRadiusKm,
                  )
                  .toDouble(),
              min: DiscoveryPolicy.minRadiusKm.toDouble(),
              max: DiscoveryPolicy.maxRadiusKm.toDouble(),
              divisions: 99,
              activeColor: OanyehColors.rubis,
              inactiveColor: OanyehColors.rose,
              onChanged: isBusy
                  ? null
                  : (double value) => onRadiusChanged(value.round()),
              onChangeEnd: isBusy || onRadiusChangeEnd == null
                  ? null
                  : (double value) => onRadiusChangeEnd!(value.round()),
            ),
          ],
        ],
      ),
    );
  }
}

class _LocationModePill extends StatelessWidget {
  const _LocationModePill({
    required this.label,
    required this.selected,
    required this.icon,
    this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? OanyehColors.rubis : OanyehColors.creme,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? OanyehColors.rubis : OanyehColors.rose,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              icon,
              size: 16,
              color: selected ? OanyehColors.creme : OanyehColors.bordeaux,
            ),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: selected ? OanyehColors.creme : OanyehColors.nuit,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
