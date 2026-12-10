import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../../core/theme/oanyeh_animations.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/journey_entities.dart';
import '../../domain/entities/journey_enums.dart';
import '../../domain/entities/journey_policy.dart';

/// Animated chapter-based 5-tier progression path (up to 30 tiers across 6
/// chapters) with bordeaux line fill, breathing active node, and padlock
/// indicators on `LOCKED` tiers (R2).
class TierProgressPath extends StatefulWidget {
  const TierProgressPath({
    required this.tiers,
    required this.selectedTierNumber,
    required this.onSelectTier,
    this.animateAmbient = true,
    super.key,
  });

  final List<JourneyTierBadge> tiers;
  final int selectedTierNumber;
  final ValueChanged<int> onSelectTier;
  final bool animateAmbient;

  static Key nodeKey(int tierNumber) => Key('journey_tier_node_$tierNumber');
  static Key chapterChipKey(int chapterNumber) =>
      Key('journey_chapter_chip_$chapterNumber');

  @override
  State<TierProgressPath> createState() => _TierProgressPathState();
}

class _TierProgressPathState extends State<TierProgressPath> {
  late int _selectedChapter;

  @override
  void initState() {
    super.initState();
    _selectedChapter = JourneyPolicy.chapterForTier(widget.selectedTierNumber);
  }

  @override
  void didUpdateWidget(covariant TierProgressPath oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedTierNumber != widget.selectedTierNumber) {
      _selectedChapter = JourneyPolicy.chapterForTier(widget.selectedTierNumber);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sorted = JourneyPolicy.sortedTiers(widget.tiers);
    if (sorted.isEmpty) {
      return const SizedBox.shrink();
    }

    final showChapters = sorted.length > JourneyPolicy.tiersPerChapter;
    if (!showChapters) {
      return _buildNodesRow(sorted);
    }

    final chapterCount =
        ((sorted.length - 1) ~/ JourneyPolicy.tiersPerChapter) + 1;
    final activeChapter = _selectedChapter.clamp(1, chapterCount);
    final startIdx = (activeChapter - 1) * JourneyPolicy.tiersPerChapter;
    final endIdx = (startIdx + JourneyPolicy.tiersPerChapter) > sorted.length
        ? sorted.length
        : startIdx + JourneyPolicy.tiersPerChapter;
    final visibleTiers = sorted.sublist(startIdx, endIdx);
    final chapterTitle = visibleTiers.first.chapterTitle;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: chapterCount,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (BuildContext context, int index) {
              final chapterNum = index + 1;
              final isSelected = chapterNum == activeChapter;
              final chStart = index * JourneyPolicy.tiersPerChapter;
              final chEnd = (chStart + JourneyPolicy.tiersPerChapter) >
                      sorted.length
                  ? sorted.length
                  : chStart + JourneyPolicy.tiersPerChapter;
              final chSlice = sorted.sublist(chStart, chEnd);
              final isUnlocked = chSlice.any(
                (JourneyTierBadge t) => t.status != TierStatus.locked,
              );

              return Semantics(
                button: true,
                selected: isSelected,
                child: InkWell(
                  key: TierProgressPath.chapterChipKey(chapterNum),
                  onTap: () {
                    setState(() => _selectedChapter = chapterNum);
                    if (!chSlice.any(
                      (JourneyTierBadge t) =>
                          t.tierNumber == widget.selectedTierNumber,
                    )) {
                      final firstUnlocked = chSlice.firstWhere(
                        (JourneyTierBadge t) => t.status != TierStatus.locked,
                        orElse: () => chSlice.first,
                      );
                      if (firstUnlocked.status != TierStatus.locked) {
                        widget.onSelectTier(firstUnlocked.tierNumber);
                      }
                    }
                  },
                  borderRadius: BorderRadius.circular(999),
                  child: Container(
                    constraints: const BoxConstraints(minHeight: 44),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? OanyehColors.bordeaux
                          : (isUnlocked
                              ? OanyehColors.white
                              : OanyehColors.rose.withValues(alpha: 0.35)),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: isSelected
                            ? OanyehColors.bordeaux
                            : OanyehColors.rose,
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        if (!isUnlocked) ...<Widget>[
                          Icon(
                            Icons.lock_outline_rounded,
                            size: 13,
                            color: isSelected
                                ? OanyehColors.creme
                                : OanyehColors.nuit.withValues(alpha: 0.65),
                          ),
                          const SizedBox(width: 4),
                        ],
                        Text(
                          l10n.journeyChapterChipLabel(chapterNum),
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: isSelected
                                ? OanyehColors.creme
                                : OanyehColors.nuit,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (chapterTitle != null && chapterTitle.trim().isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          Text(
            l10n.journeyChapterHeaderTitle(activeChapter, chapterTitle.trim()),
            style: theme.textTheme.labelMedium?.copyWith(
              color: OanyehColors.bordeaux,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
        const SizedBox(height: 12),
        _buildNodesRow(visibleTiers),
      ],
    );
  }

  Widget _buildNodesRow(List<JourneyTierBadge> nodes) {
    return Row(
      children: <Widget>[
        for (var i = 0; i < nodes.length; i++) ...<Widget>[
          _TierNode(
            badge: nodes[i],
            isSelected: nodes[i].tierNumber == widget.selectedTierNumber,
            animateAmbient: widget.animateAmbient,
            onTap: () => widget.onSelectTier(nodes[i].tierNumber),
          ),
          if (i < nodes.length - 1)
            Expanded(
              child: _TierConnector(
                isFilled: nodes[i].status == TierStatus.completed ||
                    nodes[i + 1].status != TierStatus.locked,
              ),
            ),
        ],
      ],
    );
  }
}

class _TierConnector extends StatelessWidget {
  const _TierConnector({required this.isFilled});

  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 3,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        color: OanyehColors.rose.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(999),
      ),
      clipBehavior: Clip.antiAlias,
      child: Align(
        alignment: Alignment.centerLeft,
        child: AnimatedFractionallySizedBox(
          duration: OanyehAnimations.medium,
          curve: OanyehAnimations.gentleCurve,
          widthFactor: isFilled ? 1.0 : 0.0,
          child: Container(
            color: OanyehColors.bordeaux,
          ),
        ),
      ),
    );
  }
}

class _TierNode extends StatelessWidget {
  const _TierNode({
    required this.badge,
    required this.isSelected,
    required this.animateAmbient,
    required this.onTap,
  });

  final JourneyTierBadge badge;
  final bool isSelected;
  final bool animateAmbient;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final tooltip = switch (badge.status) {
      TierStatus.completed => l10n.journeyTierNodeTooltipCompleted(
          badge.tierNumber,
        ),
      TierStatus.locked => l10n.journeyTierNodeTooltipLocked(badge.tierNumber),
      TierStatus.inProgress ||
      TierStatus.unknown =>
        l10n.journeyTierNodeTooltipUnlocked(badge.tierNumber),
    };

    final Widget circle = switch (badge.status) {
      TierStatus.completed => Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: OanyehColors.bordeaux,
            shape: BoxShape.circle,
            border: isSelected
                ? Border.all(color: OanyehColors.orDoux, width: 2.5)
                : null,
          ),
          alignment: Alignment.center,
          child: const Icon(
            Icons.check_rounded,
            size: 18,
            color: OanyehColors.creme,
          ),
        ),
      TierStatus.inProgress || TierStatus.unknown => Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: OanyehColors.white,
            shape: BoxShape.circle,
            border: Border.all(
              color: isSelected ? OanyehColors.rubis : OanyehColors.bordeaux,
              width: isSelected ? 2.6 : 1.8,
            ),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: OanyehColors.rubis.withValues(alpha: 0.2),
                blurRadius: 12,
                spreadRadius: 1,
              ),
            ],
          ),
          alignment: Alignment.center,
          child: Text(
            '${badge.tierNumber}',
            style: theme.textTheme.titleSmall?.copyWith(
              color: OanyehColors.nuit,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      TierStatus.locked => Container(
          width: 38,
          height: 38,
          padding: const EdgeInsets.symmetric(horizontal: 2),
          decoration: BoxDecoration(
            color: OanyehColors.rose.withValues(alpha: 0.45),
            shape: BoxShape.circle,
            border: Border.all(
              color: OanyehColors.rose,
              width: 1.2,
            ),
          ),
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.lock_outline_rounded,
                  size: 11,
                  color: OanyehColors.bordeaux.withValues(alpha: 0.75),
                ),
                const SizedBox(width: 1),
                Text(
                  '${badge.tierNumber}',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: OanyehColors.bordeaux.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
    };

    final shouldBreathe =
        animateAmbient && badge.status == TierStatus.inProgress;

    final animatedCircle = shouldBreathe
        ? circle
            .animate(
              onPlay: (controller) => controller.repeat(reverse: true),
            )
            .scale(
              begin: const Offset(0.96, 0.96),
              end: const Offset(1.06, 1.06),
              duration: OanyehAnimations.ringPulse,
              curve: OanyehAnimations.gentleCurve,
            )
        : circle;

    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: InkResponse(
          key: TierProgressPath.nodeKey(badge.tierNumber),
          onTap: onTap,
          radius: 24,
          child: animatedCircle,
        ),
      ),
    );
  }
}
