import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_animations.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/revelation_entities.dart';
import '../../domain/entities/revelation_enums.dart';
import '../../domain/entities/revelation_policy.dart';

/// Summary card faithful to `OANYEH_design.png` Screen 3 (D3 & R5):
/// - Animated gold ring (`#D8B16A`) `0 -> convergencePercentage%` systematically
///   displayed once `status == READY`
/// - Warm non-judgmental headline + descriptive text (R5)
/// - Clean handling of `PENDING`, `FAILED`, and transient load errors.
class ConvergenceRingCard extends StatelessWidget {
  const ConvergenceRingCard({
    required this.summary,
    required this.isRefreshing,
    required this.onRefresh,
    this.summaryFailure,
    this.animateRing = true,
    super.key,
  });

  final TierSummary? summary;
  final bool isRefreshing;
  final VoidCallback onRefresh;
  final AppFailure? summaryFailure;
  final bool animateRing;

  static const Key ringCardKey = Key('revelation_convergence_ring_card');
  static const Key refreshSummaryButtonKey =
      Key('revelation_refresh_summary_button');
  static const Key convergencePercentTextKey =
      Key('revelation_convergence_percent_text');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      key: ringCardKey,
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: OanyehColors.nuit.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: OanyehColors.rose.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: _buildContent(context, l10n, theme),
    );
  }

  Widget _buildContent(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    if (summaryFailure != null) {
      return _SummaryStateMessage(
        icon: Icons.refresh_rounded,
        title: l10n.revelationSummaryFailedTitle,
        body: summaryFailure!.toLocalizedMessage(l10n),
        actionLabel: l10n.revelationSummaryRefreshAction,
        isLoading: isRefreshing,
        onAction: onRefresh,
      );
    }

    final currentSummary = summary;
    if (currentSummary == null ||
        currentSummary.status == RevelationSummaryStatus.pending) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              if (animateRing)
                const LoadingDots(color: OanyehColors.orDoux, dotSize: 7)
              else
                const Icon(
                  Icons.hourglass_top_rounded,
                  size: 20,
                  color: OanyehColors.orDoux,
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.revelationSummaryPendingTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: OanyehColors.creme,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            l10n.revelationSummaryPendingBody,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.rose,
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              key: refreshSummaryButtonKey,
              onPressed: isRefreshing ? null : onRefresh,
              style: TextButton.styleFrom(
                foregroundColor: OanyehColors.orDoux,
              ),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(l10n.revelationSummaryRefreshAction),
            ),
          ),
        ],
      );
    }

    if (currentSummary.status == RevelationSummaryStatus.failed ||
        currentSummary.status == RevelationSummaryStatus.unknown) {
      return _SummaryStateMessage(
        icon: Icons.info_outline_rounded,
        title: l10n.revelationSummaryFailedTitle,
        body: l10n.revelationSummaryFailedBody,
        actionLabel: l10n.revelationSummaryRefreshAction,
        isLoading: isRefreshing,
        onAction: onRefresh,
      );
    }

    // READY (D3 & R5): Systematically render the animated gold convergence ring
    // as a non-judgmental thematic commonality index.
    final percentage = RevelationPolicy.clampConvergencePercentage(
      currentSummary.convergencePercentage,
    );
    final headlineText = (currentSummary.headline?.trim().isNotEmpty ?? false)
        ? currentSummary.headline!.trim()
        : l10n.revelationSummaryDefaultHeadline;
    final bodyText = currentSummary.summaryText?.trim() ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            _AnimatedGoldRing(
              targetPercentage: percentage,
              animate: animateRing,
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    headlineText,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: OanyehColors.creme,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (bodyText.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 6),
                    Text(
                      bodyText,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: OanyehColors.rose,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          l10n.revelationConvergenceRingLabel,
          style: theme.textTheme.labelSmall?.copyWith(
            color: OanyehColors.orDoux.withValues(alpha: 0.85),
            letterSpacing: 0.5,
          ),
        ),
        if (currentSummary.sharedPoints.isNotEmpty) ...<Widget>[
          const SizedBox(height: 14),
          Text(
            l10n.revelationSummarySharedPointsTitle,
            style: theme.textTheme.labelMedium?.copyWith(
              color: OanyehColors.orDoux,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          ...currentSummary.sharedPoints.map(
            (String point) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.circle,
                      size: 6,
                      color: OanyehColors.orDoux,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      point,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: OanyehColors.creme.withValues(alpha: 0.92),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _AnimatedGoldRing extends StatelessWidget {
  const _AnimatedGoldRing({
    required this.targetPercentage,
    required this.animate,
  });

  final int targetPercentage;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: animate ? 0 : targetPercentage.toDouble(),
        end: targetPercentage.toDouble(),
      ),
      duration: animate ? OanyehAnimations.convergenceFill : Duration.zero,
      curve: OanyehAnimations.selectionCurve,
      builder: (BuildContext context, double animatedValue, Widget? child) {
        final displayPercent = animatedValue.round().clamp(0, 100);
        final progress = (animatedValue / 100).clamp(0.0, 1.0);

        return SizedBox(
          width: 82,
          height: 82,
          child: CustomPaint(
            painter: _ConvergenceRingPainter(progress: progress),
            child: Center(
              child: Text(
                l10n.revelationConvergencePercentage(displayPercent),
                key: ConvergenceRingCard.convergencePercentTextKey,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: OanyehColors.creme,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ConvergenceRingPainter extends CustomPainter {
  const _ConvergenceRingPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 8.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = OanyehColors.orDoux.withValues(alpha: 0.22)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    final activePaint = Paint()
      ..color = OanyehColors.orDoux
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, trackPaint);
    if (progress > 0) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        activePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ConvergenceRingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

class _SummaryStateMessage extends StatelessWidget {
  const _SummaryStateMessage({
    required this.icon,
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.isLoading,
    required this.onAction,
  });

  final IconData icon;
  final String title;
  final String body;
  final String actionLabel;
  final bool isLoading;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Icon(icon, color: OanyehColors.orDoux, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: OanyehColors.creme,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          body,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: OanyehColors.rose,
          ),
        ),
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            key: ConvergenceRingCard.refreshSummaryButtonKey,
            onPressed: isLoading ? null : onAction,
            style: TextButton.styleFrom(
              foregroundColor: OanyehColors.orDoux,
            ),
            icon: isLoading
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: OanyehColors.orDoux,
                    ),
                  )
                : const Icon(Icons.refresh_rounded, size: 18),
            label: Text(actionLabel),
          ),
        ),
      ],
    );
  }
}
