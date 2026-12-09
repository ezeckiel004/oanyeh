import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_animations.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/theme/oanyeh_typography.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/revelation_entities.dart';
import '../../domain/entities/revelation_policy.dart';

enum RevelationCardTone { creme, bordeaux }

/// 3D-flipping answer card faithful to `OANYEH_design.png` Screen 3:
/// cream `#F7EEE6` for the caller and bordeaux `#800020` for the partner,
/// with staggered 3D `Matrix4` entrance rotation and tap-to-flip interaction.
class RevelationAnswerCard extends StatefulWidget {
  const RevelationAnswerCard({
    required this.participantLabel,
    required this.answer,
    required this.tone,
    this.staggerDelay = Duration.zero,
    this.tiltRadians = 0,
    this.animateEntrance = true,
    super.key,
  });

  final String participantLabel;
  final RevealedAnswer answer;
  final RevelationCardTone tone;
  final Duration staggerDelay;
  final double tiltRadians;
  final bool animateEntrance;

  @override
  State<RevelationAnswerCard> createState() => _RevelationAnswerCardState();
}

class _RevelationAnswerCardState extends State<RevelationAnswerCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _flipAnimation;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: OanyehAnimations.cardFlip,
      value: widget.animateEntrance ? 0.0 : 1.0,
    );
    _flipAnimation = CurvedAnimation(
      parent: _controller,
      curve: OanyehAnimations.selectionCurve,
    );

    if (widget.animateEntrance) {
      if (widget.staggerDelay == Duration.zero) {
        unawaited(_controller.forward());
      } else {
        _delayTimer = Timer(widget.staggerDelay, () {
          if (mounted) {
            unawaited(_controller.forward());
          }
        });
      }
    }
  }

  @override
  void didUpdateWidget(covariant RevelationAnswerCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.answer.answerId != widget.answer.answerId) {
      _delayTimer?.cancel();
      if (widget.animateEntrance) {
        _controller.value = 0.0;
        if (widget.staggerDelay == Duration.zero) {
          unawaited(_controller.forward());
        } else {
          _delayTimer = Timer(widget.staggerDelay, () {
            if (mounted) {
              unawaited(_controller.forward());
            }
          });
        }
      } else {
        _controller.value = 1.0;
      }
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _toggleFlip() {
    if (_controller.isAnimating) {
      return;
    }
    if (_controller.value >= 0.5) {
      unawaited(_controller.reverse());
    } else {
      unawaited(_controller.forward());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final isCreme = widget.tone == RevelationCardTone.creme;
    final bgColor = isCreme ? OanyehColors.creme : OanyehColors.bordeaux;
    final primaryTextColor = isCreme ? OanyehColors.nuit : OanyehColors.creme;
    final labelColor = isCreme ? OanyehColors.bordeaux : OanyehColors.rose;
    final borderColor = isCreme
        ? OanyehColors.rose.withValues(alpha: 0.45)
        : OanyehColors.orDoux.withValues(alpha: 0.35);

    final resolved = RevelationPolicy.resolveAnswerDisplay(widget.answer);
    final mainQuoteText = resolved.textResponse ??
        resolved.optionLabel ??
        l10n.revelationEmptyAnswerFallback;
    final showOptionBadge =
        resolved.textResponse != null && resolved.optionLabel != null;

    return GestureDetector(
      onTap: _toggleFlip,
      child: AnimatedBuilder(
        animation: _flipAnimation,
        builder: (BuildContext context, Widget? child) {
          final progress = _flipAnimation.value;
          // 0.0 -> pi (back face), 1.0 -> 0.0 (front revealed face)
          final angle = (1.0 - progress) * math.pi;
          final isFrontVisible = angle <= math.pi / 2;

          final transform = Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateY(angle);

          return Transform.rotate(
            angle: isFrontVisible ? widget.tiltRadians * progress : 0,
            child: Transform(
              alignment: Alignment.center,
              transform: transform,
              child: isFrontVisible
                  ? _CardFrontFace(
                      bgColor: bgColor,
                      borderColor: borderColor,
                      labelColor: labelColor,
                      primaryTextColor: primaryTextColor,
                      participantLabel: widget.participantLabel.toUpperCase(),
                      mainQuote: l10n.revelationQuotedAnswer(mainQuoteText),
                      optionBadge: showOptionBadge ? resolved.optionLabel : null,
                      isCreme: isCreme,
                      theme: theme,
                    )
                  : Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.rotationY(math.pi),
                      child: _CardBackFace(
                        participantLabel: widget.participantLabel.toUpperCase(),
                        hint: l10n.revelationCardBackHint,
                        isCreme: isCreme,
                        theme: theme,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }
}

class _CardFrontFace extends StatelessWidget {
  const _CardFrontFace({
    required this.bgColor,
    required this.borderColor,
    required this.labelColor,
    required this.primaryTextColor,
    required this.participantLabel,
    required this.mainQuote,
    required this.isCreme,
    required this.theme,
    this.optionBadge,
  });

  final Color bgColor;
  final Color borderColor;
  final Color labelColor;
  final Color primaryTextColor;
  final String participantLabel;
  final String mainQuote;
  final String? optionBadge;
  final bool isCreme;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor, width: 1),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  participantLabel,
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: labelColor,
                    letterSpacing: 1.4,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (optionBadge != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isCreme
                        ? OanyehColors.rose.withValues(alpha: 0.4)
                        : OanyehColors.nuit.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: isCreme
                          ? OanyehColors.bordeaux.withValues(alpha: 0.25)
                          : OanyehColors.orDoux.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    optionBadge!,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: isCreme
                          ? OanyehColors.bordeaux
                          : OanyehColors.orDoux,
                      letterSpacing: 0.3,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            mainQuote,
            style: OanyehTypography.serif(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              height: 1.4,
              color: primaryTextColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _CardBackFace extends StatelessWidget {
  const _CardBackFace({
    required this.participantLabel,
    required this.hint,
    required this.isCreme,
    required this.theme,
  });

  final String participantLabel;
  final String hint;
  final bool isCreme;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      decoration: BoxDecoration(
        color: isCreme ? OanyehColors.nuit : OanyehColors.bordeaux.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: OanyehColors.orDoux.withValues(alpha: 0.55),
          width: 1.1,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.auto_awesome_outlined,
            color: OanyehColors.orDoux,
            size: 24,
          ),
          const SizedBox(height: 8),
          Text(
            participantLabel,
            style: theme.textTheme.labelMedium?.copyWith(
              color: OanyehColors.orDoux,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            hint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: OanyehColors.rose,
            ),
          ),
        ],
      ),
    );
  }
}
