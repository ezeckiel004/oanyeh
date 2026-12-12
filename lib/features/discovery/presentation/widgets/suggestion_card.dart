import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_avatar.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/daily_suggestion.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_reference_labels.dart';

/// Card presenting one daily suggestion with partner profile summary and
/// `"Passer"` / `"Entrer en parcours"` actions.
class SuggestionCard extends StatelessWidget {
  const SuggestionCard({
    required this.suggestion,
    required this.onPass,
    required this.onInterested,
    this.referenceLabels = const DiscoveryReferenceLabels(),
    this.isSubmitting = false,
    super.key,
  });

  final DailySuggestion suggestion;
  final VoidCallback onPass;
  final VoidCallback onInterested;
  final DiscoveryReferenceLabels referenceLabels;
  final bool isSubmitting;

  static const Key passButtonKey = Key('discovery_pass_button');
  static const Key interestedButtonKey = Key('discovery_interested_button');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final profile = suggestion.profile;

    final locationLine = <String>[
      if (profile.city != null && profile.city!.trim().isNotEmpty)
        profile.city!.trim(),
      profile.countryCode.toUpperCase(),
    ].join(', ');

    final modeLabel = switch (profile.relationshipMode) {
      DiscoveryRelationshipMode.dating => l10n.discoveryModeDating,
      DiscoveryRelationshipMode.friendship => l10n.discoveryModeFriendship,
      DiscoveryRelationshipMode.both ||
      DiscoveryRelationshipMode.unknown =>
        l10n.discoveryModeBoth,
    };

    final faithLabel =
        profile.faithPreference == DiscoveryFaithPreference.withFaith
            ? l10n.discoveryFaithWith
            : l10n.discoveryFaithWithout;

    final isIncoming = suggestion.isIncomingInterest;
    final displayReasonTags = suggestion.reasonTags
        .where((String tag) => tag != 'INCOMING_INTEREST')
        .map((String tag) => _localizeReasonTag(tag, l10n))
        .toList(growable: false);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: OanyehColors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isIncoming ? OanyehColors.orDoux : OanyehColors.rose,
          width: isIncoming ? 1.8 : 1.2,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: OanyehColors.nuit.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (isIncoming) ...<Widget>[
            Container(
              key: const Key('suggestion_incoming_interest_badge'),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: OanyehColors.orDoux.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: OanyehColors.orDoux),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Icon(
                    Icons.auto_awesome_rounded,
                    size: 15,
                    color: OanyehColors.bordeaux,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.discoveryIncomingInterestBadge,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: OanyehColors.bordeaux,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
          ],
          Row(
            children: <Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.creme,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: OanyehColors.orDoux),
                ),
                child: Text(
                  l10n.discoverySuggestionRank(suggestion.rank),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: OanyehColors.bordeaux,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              if (profile.distanceKm != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: OanyehColors.orDoux.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l10n.discoveryDistanceApprox(profile.distanceKm!),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: OanyehColors.nuit,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              OanyehAvatar(
                avatarUrl: profile.avatarUrl,
                initials: profile.initials,
                radius: 29,
                borderWidth: 1.6,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${profile.displayName}, ${l10n.discoveryAgeLabel(profile.age)}',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: OanyehColors.nuit,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: <Widget>[
                        const Icon(
                          Icons.location_on_outlined,
                          size: 15,
                          color: OanyehColors.bordeaux,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            locationLine,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: OanyehColors.nuit.withValues(alpha: 0.75),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _InfoChip(
                label: modeLabel,
                backgroundColor: OanyehColors.bordeaux.withValues(alpha: 0.08),
                borderColor: OanyehColors.bordeaux.withValues(alpha: 0.4),
                foregroundColor: OanyehColors.bordeaux,
              ),
              _InfoChip(
                label: faithLabel,
                backgroundColor: OanyehColors.orDoux.withValues(alpha: 0.16),
                borderColor: OanyehColors.orDoux,
                foregroundColor: OanyehColors.nuit,
              ),
            ],
          ),
          if (profile.bio != null &&
              profile.bio!.trim().isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: OanyehColors.creme,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                profile.bio!.trim(),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: OanyehColors.nuit,
                  height: 1.5,
                ),
              ),
            ),
          ],
          if (displayReasonTags.isNotEmpty) ...<Widget>[
            const SizedBox(height: 16),
            _TagGroup(
              title: l10n.discoveryWhySuggestedTitle,
              tags: displayReasonTags,
              highlightGold: true,
            ),
          ],
          if (profile.intentions.isNotEmpty) ...<Widget>[
            const SizedBox(height: 14),
            _TagGroup(
              title: l10n.discoveryIntentionsTitle,
              tags: profile.intentions
                  .map(referenceLabels.resolveIntention)
                  .toList(growable: false),
            ),
          ],
          if (profile.values.isNotEmpty) ...<Widget>[
            const SizedBox(height: 14),
            _TagGroup(
              title: l10n.discoveryValuesTitle,
              tags: profile.values
                  .map(referenceLabels.resolveValue)
                  .toList(growable: false),
            ),
          ],
          const SizedBox(height: 22),
          Row(
            children: <Widget>[
              Expanded(
                flex: 2,
                child: OutlinedButton(
                  key: passButtonKey,
                  onPressed: isSubmitting ? null : onPass,
                  child: Text(l10n.discoveryActionPass),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 3,
                child: OanyehButton(
                  key: interestedButtonKey,
                  label: l10n.discoveryActionInterested,
                  isLoading: isSubmitting,
                  onPressed: isSubmitting ? null : onInterested,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  static String _localizeReasonTag(String tag, AppLocalizations l10n) {
    return switch (tag.trim().toUpperCase()) {
      'SHARED_VALUES' => l10n.discoveryReasonSharedValues,
      'SHARED_INTENTIONS' => l10n.discoveryReasonSharedIntentions,
      'SAME_CITY' => l10n.discoveryReasonSameCity,
      'NEARBY' => l10n.discoveryReasonNearby,
      'SAME_COUNTRY' => l10n.discoveryReasonSameCountry,
      _ => tag,
    };
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.backgroundColor,
    required this.borderColor,
    required this.foregroundColor,
  });

  final String label;
  final Color backgroundColor;
  final Color borderColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: foregroundColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _TagGroup extends StatelessWidget {
  const _TagGroup({
    required this.title,
    required this.tags,
    this.highlightGold = false,
  });

  final String title;
  final List<String> tags;
  final bool highlightGold;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title.toUpperCase(),
          style: theme.textTheme.labelSmall?.copyWith(
            color: OanyehColors.bordeaux,
            letterSpacing: 1.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          children: tags
              .map(
                (String tag) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: highlightGold
                        ? OanyehColors.orDoux.withValues(alpha: 0.16)
                        : OanyehColors.creme,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: highlightGold
                          ? OanyehColors.orDoux
                          : OanyehColors.rose,
                    ),
                  ),
                  child: Text(
                    tag,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.nuit,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              )
              .toList(growable: false),
        ),
      ],
    );
  }
}
