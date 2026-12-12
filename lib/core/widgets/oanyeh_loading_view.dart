import 'dart:async';

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../theme/oanyeh_colors.dart';
import 'loading_dots.dart';

/// Standard OANYEH loading indicator that reveals a gentle server-wakeup hint
/// if loading lasts longer than [slowThreshold].
class OanyehLoadingView extends StatefulWidget {
  const OanyehLoadingView({
    this.label,
    this.slowThreshold = const Duration(seconds: 4),
    super.key,
  });

  final String? label;
  final Duration slowThreshold;

  @override
  State<OanyehLoadingView> createState() => _OanyehLoadingViewState();
}

class _OanyehLoadingViewState extends State<OanyehLoadingView> {
  Timer? _timer;
  bool _showSlowHint = false;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.slowThreshold, () {
      if (mounted) {
        setState(() => _showSlowHint = true);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const LoadingDots(color: OanyehColors.bordeaux),
          const SizedBox(height: 16),
          Text(
            widget.label ?? l10n.commonLoading,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.bordeaux,
            ),
          ),
          if (_showSlowHint) ...<Widget>[
            const SizedBox(height: 10),
            Text(
              l10n.discoveryServerWakeupHint,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.nuit.withValues(alpha: 0.7),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
