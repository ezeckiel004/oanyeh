import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';

enum DiscoveryBannerTone { error, info, success }

/// Inline feedback banner for discovery decisions, location hints, and API errors.
class DiscoveryFeedbackBanner extends StatelessWidget {
  const DiscoveryFeedbackBanner({
    required this.message,
    this.tone = DiscoveryBannerTone.error,
    this.actionLabel,
    this.onActionPressed,
    super.key,
  });

  final String message;
  final DiscoveryBannerTone tone;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final (Color background, Color border, Color foreground, IconData icon) =
        switch (tone) {
      DiscoveryBannerTone.error => (
          OanyehColors.rubis.withValues(alpha: 0.10),
          OanyehColors.rubis,
          OanyehColors.rubis,
          Icons.error_outline_rounded,
        ),
      DiscoveryBannerTone.info => (
          OanyehColors.orDoux.withValues(alpha: 0.18),
          OanyehColors.orDoux,
          OanyehColors.nuit,
          Icons.info_outline_rounded,
        ),
      DiscoveryBannerTone.success => (
          OanyehColors.orDoux.withValues(alpha: 0.22),
          OanyehColors.orDoux,
          OanyehColors.nuit,
          Icons.check_circle_outline_rounded,
        ),
    };

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border.withValues(alpha: 0.7)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(icon, size: 18, color: foreground),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (actionLabel != null && onActionPressed != null) ...<Widget>[
            const SizedBox(height: 6),
            TextButton(
              onPressed: onActionPressed,
              style: TextButton.styleFrom(
                foregroundColor: foreground,
                padding: EdgeInsets.zero,
                minimumSize: const Size(0, 32),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                actionLabel!,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: foreground,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
