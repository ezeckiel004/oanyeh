import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_animations.dart';
import '../../../../core/theme/oanyeh_colors.dart';

/// Answer choice tile with tactile press feedback and ruby `#9B111E` selection
/// fill matching OANYEH Screen 2.
class QuestionOptionTile extends StatefulWidget {
  const QuestionOptionTile({
    required this.label,
    required this.isSelected,
    required this.isEnabled,
    this.onTap,
    super.key,
  });

  final String label;
  final bool isSelected;
  final bool isEnabled;
  final VoidCallback? onTap;

  @override
  State<QuestionOptionTile> createState() => _QuestionOptionTileState();
}

class _QuestionOptionTileState extends State<QuestionOptionTile> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isSelected = widget.isSelected;
    final canTap = widget.isEnabled && widget.onTap != null;

    return GestureDetector(
      onTapDown: canTap ? (_) => setState(() => _isPressed = true) : null,
      onTapUp: canTap ? (_) => setState(() => _isPressed = false) : null,
      onTapCancel: canTap ? () => setState(() => _isPressed = false) : null,
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: OanyehAnimations.fast,
        curve: OanyehAnimations.selectionCurve,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: canTap ? widget.onTap : null,
            borderRadius: BorderRadius.circular(16),
            child: AnimatedContainer(
              duration: OanyehAnimations.fast,
              curve: OanyehAnimations.selectionCurve,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: isSelected ? OanyehColors.rubis : OanyehColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? OanyehColors.rubis : OanyehColors.rose,
                  width: isSelected ? 1.5 : 1.1,
                ),
                boxShadow: isSelected
                    ? <BoxShadow>[
                        BoxShadow(
                          color: OanyehColors.rubis.withValues(alpha: 0.22),
                          blurRadius: 14,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      widget.label,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: isSelected
                            ? OanyehColors.creme
                            : OanyehColors.nuit,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                    ),
                  ),
                  AnimatedSwitcher(
                    duration: OanyehAnimations.fast,
                    child: isSelected
                        ? const Icon(
                            Icons.check_rounded,
                            key: ValueKey<String>('selected_check'),
                            size: 20,
                            color: OanyehColors.creme,
                          )
                        : const SizedBox(
                            key: ValueKey<String>('unselected_empty'),
                            width: 20,
                            height: 20,
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
