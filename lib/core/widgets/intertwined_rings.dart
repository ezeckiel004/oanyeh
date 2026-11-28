import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/oanyeh_animations.dart';
import '../theme/oanyeh_colors.dart';

/// Signature OANYEH emblem: cream left ring and soft-gold right ring intertwined
/// with spring entrance and gentle gold halo pulse.
class IntertwinedRings extends StatelessWidget {
  const IntertwinedRings({
    this.size = 112,
    this.animate = true,
    super.key,
  });

  final double size;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final ringDiameter = size * 0.62;
    final overlapOffset = size * 0.18;

    final leftRing = _RingCircle(
      diameter: ringDiameter,
      color: OanyehColors.creme,
      strokeWidth: 3.2,
    );

    final rightRing = _RingCircle(
      diameter: ringDiameter,
      color: OanyehColors.orDoux,
      strokeWidth: 3.2,
      hasHalo: true,
    );

    final content = SizedBox(
      width: size,
      height: ringDiameter + 16,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Transform.translate(
            offset: Offset(-overlapOffset, 0),
            child: animate
                ? leftRing.animate().slideX(
                      begin: -0.45,
                      end: 0,
                      duration: OanyehAnimations.ringEntrance,
                      curve: OanyehAnimations.springCurve,
                    )
                : leftRing,
          ),
          Transform.translate(
            offset: Offset(overlapOffset, 0),
            child: animate
                ? rightRing
                    .animate(
                      onPlay: (controller) => controller.repeat(reverse: true),
                    )
                    .scale(
                      begin: const Offset(0.98, 0.98),
                      end: const Offset(1.03, 1.03),
                      duration: OanyehAnimations.ringPulse,
                      curve: OanyehAnimations.gentleCurve,
                    )
                : rightRing,
          ),
        ],
      ),
    );

    return content;
  }
}

class _RingCircle extends StatelessWidget {
  const _RingCircle({
    required this.diameter,
    required this.color,
    required this.strokeWidth,
    this.hasHalo = false,
  });

  final double diameter;
  final Color color;
  final double strokeWidth;
  final bool hasHalo;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: strokeWidth),
        boxShadow: hasHalo
            ? <BoxShadow>[
                BoxShadow(
                  color: OanyehColors.orDoux.withValues(alpha: 0.32),
                  blurRadius: 18,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
    );
  }
}
