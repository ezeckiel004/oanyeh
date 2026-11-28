import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../theme/oanyeh_animations.dart';
import '../theme/oanyeh_colors.dart';

/// Three gentle wave-animated waiting dots used across OANYEH waiting states.
class LoadingDots extends StatelessWidget {
  const LoadingDots({
    this.color = OanyehColors.rose,
    this.dotSize = 8,
    this.spacing = 6,
    super.key,
  });

  final Color color;
  final double dotSize;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List<Widget>.generate(3, (int index) {
        final dot = Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        );

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: spacing / 2),
          child: dot
              .animate(
                delay: Duration(milliseconds: index * 160),
                onPlay: (controller) => controller.repeat(reverse: true),
              )
              .fade(
                begin: 0.35,
                end: 1.0,
                duration: OanyehAnimations.loadingWave,
                curve: OanyehAnimations.gentleCurve,
              )
              .slideY(
                begin: 0.18,
                end: -0.18,
                duration: OanyehAnimations.loadingWave,
                curve: OanyehAnimations.gentleCurve,
              ),
        );
      }),
    );
  }
}
