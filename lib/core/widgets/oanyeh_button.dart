import 'package:flutter/material.dart';

import '../theme/oanyeh_animations.dart';
import '../theme/oanyeh_colors.dart';

enum OanyehButtonVariant { primary, inverted, outlined }

/// Branded pill CTA button with tactile press feedback.
class OanyehButton extends StatefulWidget {
  const OanyehButton({
    required this.label,
    this.onPressed,
    this.variant = OanyehButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final OanyehButtonVariant variant;
  final bool isLoading;
  final Widget? icon;

  @override
  State<OanyehButton> createState() => _OanyehButtonState();
}

class _OanyehButtonState extends State<OanyehButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null && !widget.isLoading;

    final (Color background, Color foreground, BorderSide? border) =
        switch (widget.variant) {
      OanyehButtonVariant.primary => (
          OanyehColors.rubis,
          OanyehColors.creme,
          null,
        ),
      OanyehButtonVariant.inverted => (
          OanyehColors.creme,
          OanyehColors.nuit,
          null,
        ),
      OanyehButtonVariant.outlined => (
          Colors.transparent,
          OanyehColors.creme,
          const BorderSide(color: OanyehColors.orDoux, width: 1.25),
        ),
    };

    return GestureDetector(
      onTapDown: enabled ? (_) => setState(() => _isPressed = true) : null,
      onTapUp: enabled ? (_) => setState(() => _isPressed = false) : null,
      onTapCancel: enabled ? () => setState(() => _isPressed = false) : null,
      child: AnimatedScale(
        scale: _isPressed ? 0.98 : 1.0,
        duration: OanyehAnimations.fast,
        curve: OanyehAnimations.selectionCurve,
        child: SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            onPressed: enabled ? widget.onPressed : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: background,
              foregroundColor: foreground,
              disabledBackgroundColor: background.withValues(alpha: 0.45),
              disabledForegroundColor: foreground.withValues(alpha: 0.6),
              elevation: 0,
              shape: StadiumBorder(side: border ?? BorderSide.none),
            ),
            child: widget.isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(foreground),
                    ),
                  )
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      if (widget.icon != null) ...<Widget>[
                        widget.icon!,
                        const SizedBox(width: 10),
                      ],
                      Text(widget.label),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
