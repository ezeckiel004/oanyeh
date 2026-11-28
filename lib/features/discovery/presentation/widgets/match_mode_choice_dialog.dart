import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/discovery_enums.dart';

/// Prompts the user to pick `DATING` or `FRIENDSHIP` when a compatible partner
/// accepts both modes (`BOTH`).
class MatchModeChoiceDialog extends StatelessWidget {
  const MatchModeChoiceDialog({
    required this.partnerName,
    super.key,
  });

  final String partnerName;

  static const Key datingOptionKey = Key('discovery_mode_choice_dating');
  static const Key friendshipOptionKey = Key('discovery_mode_choice_friendship');
  static const Key cancelButtonKey = Key('discovery_mode_choice_cancel');

  static Future<DiscoveryMatchMode?> show(
    BuildContext context, {
    required String partnerName,
  }) {
    return showDialog<DiscoveryMatchMode>(
      context: context,
      builder: (_) => MatchModeChoiceDialog(partnerName: partnerName),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return AlertDialog(
      backgroundColor: OanyehColors.creme,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: OanyehColors.orDoux),
      ),
      title: Text(
        l10n.discoveryChooseModeTitle,
        style: theme.textTheme.headlineMedium?.copyWith(
          color: OanyehColors.nuit,
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            l10n.discoveryChooseModeSubtitle(partnerName),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.nuit.withValues(alpha: 0.85),
            ),
          ),
          const SizedBox(height: 16),
          _ModeOptionTile(
            key: datingOptionKey,
            icon: Icons.favorite_outline_rounded,
            title: l10n.discoveryModeDating,
            description: l10n.discoveryChooseModeDatingDesc,
            onTap: () => Navigator.of(context).pop(DiscoveryMatchMode.dating),
          ),
          const SizedBox(height: 10),
          _ModeOptionTile(
            key: friendshipOptionKey,
            icon: Icons.people_outline_rounded,
            title: l10n.discoveryModeFriendship,
            description: l10n.discoveryChooseModeFriendshipDesc,
            onTap: () =>
                Navigator.of(context).pop(DiscoveryMatchMode.friendship),
          ),
        ],
      ),
      actions: <Widget>[
        TextButton(
          key: cancelButtonKey,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
      ],
    );
  }
}

class _ModeOptionTile extends StatelessWidget {
  const _ModeOptionTile({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
    super.key,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: OanyehColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: OanyehColors.rose),
        ),
        child: Row(
          children: <Widget>[
            CircleAvatar(
              backgroundColor: OanyehColors.rubis.withValues(alpha: 0.10),
              foregroundColor: OanyehColors.rubis,
              child: Icon(icon, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: OanyehColors.nuit,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.nuit.withValues(alpha: 0.72),
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: OanyehColors.bordeaux,
            ),
          ],
        ),
      ),
    );
  }
}
