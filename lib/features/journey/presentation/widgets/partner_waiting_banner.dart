import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../l10n/app_localizations.dart';

/// Bottom soft-wave waiting banner updated via WebSocket `journey.partner_answered`
/// without ever displaying partner answer content (R1).
class PartnerWaitingBanner extends StatelessWidget {
  const PartnerWaitingBanner({
    required this.partnerName,
    required this.myAnsweredCount,
    required this.partnerAnsweredCount,
    required this.totalQuestions,
    this.animateDots = true,
    super.key,
  });

  final String partnerName;
  final int myAnsweredCount;
  final int partnerAnsweredCount;
  final int totalQuestions;
  final bool animateDots;

  static const Key bannerKey = Key('journey_partner_waiting_banner');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final String headline;
    if (myAnsweredCount >= totalQuestions &&
        partnerAnsweredCount < totalQuestions) {
      headline = l10n.journeyWaitingAfterMyAllTitle(partnerName);
    } else if (partnerAnsweredCount >= totalQuestions &&
        myAnsweredCount < totalQuestions) {
      headline = l10n.journeyPartnerFinishedPrompt(partnerName);
    } else {
      headline = l10n.journeyWaitingPartnerTitle(partnerName);
    }

    return Container(
      key: bannerKey,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: OanyehColors.rose.withValues(alpha: 0.42),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: OanyehColors.bordeaux.withValues(alpha: 0.35),
          width: 1,
        ),
      ),
      child: Row(
        children: <Widget>[
          if (animateDots)
            const LoadingDots(
              color: OanyehColors.bordeaux,
              dotSize: 7,
              spacing: 5,
            )
          else
            const _StaticDots(),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  headline,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.nuit,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (partnerAnsweredCount > 0) ...<Widget>[
                  const SizedBox(height: 3),
                  Text(
                    l10n.journeyWaitingPartnerProgress(
                      partnerAnsweredCount,
                      totalQuestions,
                      partnerName,
                    ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.bordeaux,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StaticDots extends StatelessWidget {
  const _StaticDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(3, (int _) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2.5),
          child: Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: OanyehColors.bordeaux,
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }
}
