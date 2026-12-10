import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';

/// Informative banner displayed when the duo reaches the 2-tiers-per-UTC-day
/// rhythm cap, inviting them to talk with Oanyeh in chat until midnight UTC.
class DailyLimitBannerCard extends StatelessWidget {
  const DailyLimitBannerCard({
    required this.completedTodayCount,
    required this.dailyLimit,
    required this.onOpenChat,
    this.nextTierAvailableAt,
    super.key,
  });

  final int completedTodayCount;
  final int dailyLimit;
  final DateTime? nextTierAvailableAt;
  final VoidCallback onOpenChat;

  static const Key cardKey = Key('journey_daily_limit_banner');
  static const Key openChatButtonKey = Key('journey_daily_limit_chat_button');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final resetLabel = _formatResetTime(l10n, nextTierAvailableAt);

    return Semantics(
      container: true,
      label: l10n.journeyDailyLimitTitle,
      child: Container(
        key: cardKey,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: OanyehColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: OanyehColors.orDoux,
            width: 1.3,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: OanyehColors.orDoux.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.nights_stay_rounded,
                    size: 18,
                    color: OanyehColors.bordeaux,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.journeyDailyLimitTitle,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: OanyehColors.nuit,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.journeyDailyLimitProgress(
                          completedTodayCount,
                          dailyLimit,
                        ),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: OanyehColors.bordeaux,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              resetLabel,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.nuit.withValues(alpha: 0.85),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            OanyehButton(
              key: openChatButtonKey,
              label: l10n.journeyDailyLimitChatAction,
              onPressed: onOpenChat,
            ),
          ],
        ),
      ),
    );
  }

  String _formatResetTime(AppLocalizations l10n, DateTime? nextAvailableAt) {
    if (nextAvailableAt == null) {
      return l10n.journeyDailyLimitBodyFallback;
    }
    final local = nextAvailableAt.toLocal();
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return l10n.journeyDailyLimitBodyWithTime('$hh:$mm');
  }
}
