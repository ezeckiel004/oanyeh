import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/match_entities.dart';

/// Card displaying an active match with journey, chat, and unmatch actions.
class MatchCard extends StatelessWidget {
  const MatchCard({
    required this.match,
    required this.onUnmatch,
    this.onOpenJourney,
    this.onOpenChat,
    this.isUnmatching = false,
    super.key,
  });

  final MatchItem match;
  final VoidCallback? onOpenJourney;
  final VoidCallback? onOpenChat;
  final VoidCallback onUnmatch;
  final bool isUnmatching;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final partner = match.partner;
    final modeLabel = match.effectiveMode == DiscoveryMatchMode.friendship
        ? l10n.discoveryModeFriendship
        : l10n.discoveryModeDating;

    final locationLine = <String>[
      if (partner.city != null && partner.city!.trim().isNotEmpty)
        partner.city!.trim(),
      partner.countryCode.toUpperCase(),
    ].join(', ');

    final matchedDateLabel = _formatUtcDate(match.matchedAt);

    return Container(
      padding: const EdgeInsets.all(18),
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
              CircleAvatar(
                radius: 26,
                backgroundColor: OanyehColors.bordeaux,
                foregroundColor: OanyehColors.creme,
                child: Text(
                  partner.initials,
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
                      '${partner.displayName}, ${l10n.discoveryAgeLabel(partner.age)}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: OanyehColors.nuit,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      locationLine,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: OanyehColors.nuit.withValues(alpha: 0.72),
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
                  color: OanyehColors.creme,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: OanyehColors.orDoux),
                ),
                child: Text(
                  modeLabel,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: OanyehColors.bordeaux,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Text(
                l10n.discoveryMatchMatchedOn(matchedDateLabel),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: OanyehColors.nuit.withValues(alpha: 0.65),
                ),
              ),
              if (partner.distanceKm != null) ...<Widget>[
                const SizedBox(width: 10),
                Text(
                  '• ${l10n.discoveryDistanceApprox(partner.distanceKm!)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: OanyehColors.bordeaux,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: ElevatedButton.icon(
                  key: Key('match_open_journey_${match.matchId}'),
                  onPressed: isUnmatching ? null : onOpenJourney,
                  icon: const Icon(Icons.route_rounded, size: 17),
                  label: Text(l10n.discoveryMatchOpenJourney),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  key: Key('match_open_chat_${match.matchId}'),
                  onPressed: isUnmatching ? null : onOpenChat,
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 17),
                  label: Text(l10n.discoveryMatchOpenChat),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              key: Key('match_unmatch_${match.matchId}'),
              onPressed: isUnmatching ? null : onUnmatch,
              style: TextButton.styleFrom(
                foregroundColor: OanyehColors.rubis,
              ),
              icon: isUnmatching
                  ? const SizedBox(
                      width: 14,
                      height: 14,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: OanyehColors.rubis,
                      ),
                    )
                  : const Icon(Icons.link_off_rounded, size: 16),
              label: Text(l10n.discoveryUnmatchAction),
            ),
          ),
        ],
      ),
    );
  }

  static String _formatUtcDate(DateTime dateTime) {
    final local = dateTime.toLocal();
    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    return '$day/$month/${local.year}';
  }
}
