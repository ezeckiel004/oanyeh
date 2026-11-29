import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';

enum JourneyBannerTone { info, success, error }

/// Inline feedback banner for journey errors (e.g. `403 TIER_LOCKED`),
/// answer confirmations, and closed-journey notices.
class JourneyFeedbackBanner extends StatelessWidget {
  const JourneyFeedbackBanner({
    required this.message,
    required this.tone,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String message;
  final JourneyBannerTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final (Color bg, Color border, Color fg, IconData icon) = switch (tone) {
      JourneyBannerTone.error => (
          OanyehColors.rubis.withValues(alpha: 0.08),
          OanyehColors.rubis.withValues(alpha: 0.45),
          OanyehColors.rubis,
          Icons.lock_outline_rounded,
        ),
      JourneyBannerTone.success => (
          OanyehColors.bordeaux.withValues(alpha: 0.08),
          OanyehColors.bordeaux.withValues(alpha: 0.35),
          OanyehColors.bordeaux,
          Icons.check_circle_outline_rounded,
        ),
      JourneyBannerTone.info => (
          OanyehColors.orDoux.withValues(alpha: 0.16),
          OanyehColors.orDoux.withValues(alpha: 0.65),
          OanyehColors.nuit,
          Icons.auto_awesome_outlined,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 18, color: fg),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ),
          if (actionLabel != null && onAction != null) ...<Widget>[
            const SizedBox(width: 8),
            TextButton(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: fg,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(actionLabel!),
            ),
          ],
        ],
      ),
    );
  }
}
