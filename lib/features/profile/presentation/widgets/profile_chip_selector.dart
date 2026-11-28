import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_animations.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../domain/entities/reference_item.dart';

/// Multi-select chip selector enforcing bounded selection (e.g., 1..3 or 1..5).
class ProfileChipSelector extends StatelessWidget {
  const ProfileChipSelector({
    required this.items,
    required this.selectedKeys,
    required this.maxSelection,
    required this.onToggle,
    required this.emptyLabel,
    this.errorText,
    this.keyPrefix = 'profile_chip',
    super.key,
  });

  final List<ProfileReferenceItem> items;
  final List<String> selectedKeys;
  final int maxSelection;
  final ValueChanged<String> onToggle;
  final String emptyLabel;
  final String? errorText;
  final String keyPrefix;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (items.isEmpty) {
      return Text(
        emptyLabel,
        style: theme.textTheme.bodySmall?.copyWith(
          color: OanyehColors.bordeaux,
        ),
      );
    }

    final reachedMax = selectedKeys.length >= maxSelection;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: items.map((ProfileReferenceItem item) {
            final isSelected = selectedKeys.contains(item.key);
            final isDisabled = !isSelected && reachedMax;

            return Semantics(
              button: true,
              selected: isSelected,
              enabled: !isDisabled,
              label: item.label,
              child: InkWell(
                key: Key('${keyPrefix}_${item.key}'),
                onTap: isDisabled ? null : () => onToggle(item.key),
                borderRadius: BorderRadius.circular(24),
                child: AnimatedContainer(
                  duration: OanyehAnimations.fast,
                  curve: OanyehAnimations.selectionCurve,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? OanyehColors.rubis
                        : (isDisabled
                            ? OanyehColors.creme.withValues(alpha: 0.55)
                            : OanyehColors.creme),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isSelected
                          ? OanyehColors.rubis
                          : (isDisabled
                              ? OanyehColors.rose.withValues(alpha: 0.6)
                              : OanyehColors.orDoux),
                      width: isSelected ? 1.5 : 1.0,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      if (isSelected) ...<Widget>[
                        const Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: OanyehColors.creme,
                        ),
                        const SizedBox(width: 6),
                      ],
                      Text(
                        item.label,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: isSelected
                              ? OanyehColors.creme
                              : (isDisabled
                                  ? OanyehColors.nuit.withValues(alpha: 0.45)
                                  : OanyehColors.nuit),
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        if (errorText != null) ...<Widget>[
          const SizedBox(height: 8),
          Text(
            errorText!,
            style: theme.textTheme.bodySmall?.copyWith(
              color: OanyehColors.rubis,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ],
    );
  }
}
