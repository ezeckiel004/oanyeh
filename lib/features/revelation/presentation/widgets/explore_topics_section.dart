import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';

/// Displays the `"À EXPLORER ENSEMBLE"` chips and suggested icebreakers
/// faithful to `OANYEH_design.png` Screen 3 (R5).
class ExploreTopicsSection extends StatelessWidget {
  const ExploreTopicsSection({
    required this.topicsToExplore,
    required this.suggestedIcebreakers,
    super.key,
  });

  final List<String> topicsToExplore;
  final List<String> suggestedIcebreakers;

  static const Key sectionKey = Key('revelation_explore_topics_section');

  @override
  Widget build(BuildContext context) {
    if (topicsToExplore.isEmpty && suggestedIcebreakers.isEmpty) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Column(
      key: sectionKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (topicsToExplore.isNotEmpty) ...<Widget>[
          Text(
            l10n.revelationTopicsToExploreTitle,
            style: theme.textTheme.labelMedium?.copyWith(
              color: OanyehColors.orDoux,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: topicsToExplore.map((String topic) {
              return Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.bordeaux.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(
                    color: OanyehColors.rose.withValues(alpha: 0.35),
                  ),
                ),
                child: Text(
                  topic,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: OanyehColors.creme,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(growable: false),
          ),
        ],
        if (suggestedIcebreakers.isNotEmpty) ...<Widget>[
          SizedBox(height: topicsToExplore.isNotEmpty ? 20 : 0),
          Text(
            l10n.revelationIcebreakersTitle,
            style: theme.textTheme.labelMedium?.copyWith(
              color: OanyehColors.orDoux,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          ...suggestedIcebreakers.map(
            (String prompt) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.nuit.withValues(alpha: 0.55),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: OanyehColors.orDoux.withValues(alpha: 0.28),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Padding(
                      padding: EdgeInsets.only(top: 2),
                      child: Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 16,
                        color: OanyehColors.orDoux,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        prompt,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: OanyehColors.creme.withValues(alpha: 0.94),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
