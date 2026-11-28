import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';

enum SafetyBannerTone { error, info, success }

/// Inline feedback banner for safety actions, validation errors, and RGPD notices.
class SafetyFeedbackBanner extends StatelessWidget {
  const SafetyFeedbackBanner({
    required this.message,
    this.tone = SafetyBannerTone.error,
    this.subtitle,
    super.key,
  });

  final String message;
  final SafetyBannerTone tone;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final (Color background, Color border, Color foreground, IconData icon) =
        switch (tone) {
      SafetyBannerTone.error => (
          OanyehColors.rubis.withValues(alpha: 0.10),
          OanyehColors.rubis,
          OanyehColors.rubis,
          Icons.error_outline_rounded,
        ),
      SafetyBannerTone.info => (
          OanyehColors.orDoux.withValues(alpha: 0.18),
          OanyehColors.orDoux,
          OanyehColors.nuit,
          Icons.info_outline_rounded,
        ),
      SafetyBannerTone.success => (
          OanyehColors.orDoux.withValues(alpha: 0.24),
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
        border: Border.all(color: border.withValues(alpha: 0.75)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(icon, size: 18, color: foreground),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  message,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: foreground,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (subtitle != null && subtitle!.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: foreground.withValues(alpha: 0.9),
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
