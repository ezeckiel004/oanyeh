import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_animations.dart';
import '../../../../core/theme/oanyeh_colors.dart';

/// Selectable pill option matching Screen 1 of `OANYEH_design.png`.
class OnboardingOptionPill extends StatelessWidget {
  const OnboardingOptionPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.accentGoldWhenSelected = false,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool accentGoldWhenSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = selected
        ? (accentGoldWhenSelected
            ? OanyehColors.nuit.withValues(alpha: 0.85)
            : OanyehColors.creme)
        : OanyehColors.nuit.withValues(alpha: 0.42);
    final borderColor = selected
        ? (accentGoldWhenSelected ? OanyehColors.orDoux : OanyehColors.creme)
        : OanyehColors.rose.withValues(alpha: 0.35);
    final textColor = selected
        ? (accentGoldWhenSelected ? OanyehColors.creme : OanyehColors.nuit)
        : OanyehColors.rose;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(28),
          child: AnimatedContainer(
            duration: OanyehAnimations.fast,
            curve: OanyehAnimations.selectionCurve,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                color: borderColor,
                width: selected ? 1.4 : 1.0,
              ),
            ),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Text(
                    label,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: textColor,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _OptionRadioCircle(
                  selected: selected,
                  accentGold: accentGoldWhenSelected,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionRadioCircle extends StatelessWidget {
  const _OptionRadioCircle({
    required this.selected,
    required this.accentGold,
  });

  final bool selected;
  final bool accentGold;

  @override
  Widget build(BuildContext context) {
    final ringColor = selected
        ? (accentGold ? OanyehColors.orDoux : OanyehColors.rubis)
        : OanyehColors.rose.withValues(alpha: 0.75);

    return AnimatedContainer(
      duration: OanyehAnimations.fast,
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: ringColor, width: 1.5),
      ),
      alignment: Alignment.center,
      child: AnimatedScale(
        scale: selected ? 1.0 : 0.0,
        duration: OanyehAnimations.fast,
        curve: OanyehAnimations.selectionCurve,
        child: Container(
          width: 9,
          height: 9,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: accentGold ? OanyehColors.orDoux : OanyehColors.rubis,
          ),
        ),
      ),
    );
  }
}
