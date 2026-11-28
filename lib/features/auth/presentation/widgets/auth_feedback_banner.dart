import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';

enum AuthBannerTone { error, info, success }

/// Inline feedback banner for auth validation, API failures, and OTP notices.
class AuthFeedbackBanner extends StatelessWidget {
  const AuthFeedbackBanner({
    required this.message,
    this.tone = AuthBannerTone.error,
    this.actionLabel,
    this.onActionPressed,
    super.key,
  });

  final String message;
  final AuthBannerTone tone;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final (Color background, Color border, Color foreground, IconData icon) =
        switch (tone) {
      AuthBannerTone.error => (
          OanyehColors.rubis.withValues(alpha: 0.10),
          OanyehColors.rubis,
          OanyehColors.rubis,
          Icons.error_outline_rounded,
        ),
      AuthBannerTone.info => (
          OanyehColors.orDoux.withValues(alpha: 0.16),
          OanyehColors.orDoux,
          OanyehColors.nuit,
          Icons.info_outline_rounded,
        ),
      AuthBannerTone.success => (
          OanyehColors.orDoux.withValues(alpha: 0.18),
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
        border: Border.all(color: border.withValues(alpha: 0.65)),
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
