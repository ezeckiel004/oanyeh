import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/theme/oanyeh_typography.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/revelation_entities.dart';
import '../../domain/entities/revelation_enums.dart';
import '../../domain/entities/revelation_policy.dart';
import '../providers/revelation_notifier.dart';
import '../widgets/convergence_ring_card.dart';
import '../widgets/explore_topics_section.dart';
import '../widgets/revelation_answer_card.dart';

/// Main F5 Revelation screen faithful to `OANYEH_design.png` Screen 3:
/// - Deep bordeaux/night gradient (`#800020` -> `#3B0A14`)
/// - `"VOS RÉPONSES SONT RÉVÉLÉES"`
/// - 3D-flipping cream (`#F7EEE6`) vs bordeaux (`#800020`) participant cards
/// - Animated gold convergence ring `0 -> X%` (`#D8B16A`) on `READY` (D3, R5)
/// - `"À EXPLORER ENSEMBLE"` chips & icebreakers
/// - `"Passer au palier X"` button gated by `nextTierUnlocked` (R2)
/// - Proper `403 TIER_NOT_REVEALED` (R1) and `PENDING` / `FAILED` handling.
class RevelationPage extends ConsumerStatefulWidget {
  const RevelationPage({
    required this.journeyId,
    required this.tierNumber,
    this.animateAmbient = true,
    this.enableSummaryPolling = true,
    super.key,
  });

  final String journeyId;
  final int tierNumber;
  final bool animateAmbient;
  final bool enableSummaryPolling;

  static const Key backButtonKey = Key('revelation_back_button');
  static const Key retryButtonKey = Key('revelation_retry_button');
  static const Key backToTierButtonKey = Key('revelation_back_to_tier_button');
  static const Key nextTierButtonKey = Key('revelation_next_tier_button');
  static const Key journeyCompletedCardKey =
      Key('revelation_journey_completed_card');

  static Key myCardKey(int index) => Key('revelation_my_card_$index');
  static Key partnerCardKey(int index) => Key('revelation_partner_card_$index');

  @override
  ConsumerState<RevelationPage> createState() => _RevelationPageState();
}

class _RevelationPageState extends ConsumerState<RevelationPage> {
  RevelationNotifier? _notifier;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(_load);
  }

  @override
  void didUpdateWidget(covariant RevelationPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.journeyId != widget.journeyId ||
        oldWidget.tierNumber != widget.tierNumber) {
      Future<void>.microtask(_load);
    }
  }

  @override
  void dispose() {
    _notifier?.stopSession();
    super.dispose();
  }

  Future<void> _load() {
    if (!mounted) {
      return Future<void>.value();
    }
    final notifier = ref.read(revelationNotifierProvider.notifier);
    _notifier = notifier;
    return notifier.loadRevelation(
          journeyId: widget.journeyId,
          tierNumber: widget.tierNumber,
          enableSummaryPolling: widget.enableSummaryPolling,
        );
  }

  void _navigateBackToTier() {
    context.go(AppRoutes.journeyTierPath(widget.journeyId, widget.tierNumber));
  }

  void _navigateBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      _navigateBackToTier();
    }
  }

  String _categoryLabel(
    AppLocalizations l10n,
    RevelationQuestionCategory category,
  ) {
    return switch (category) {
      RevelationQuestionCategory.dailyLife => l10n.revelationCategoryDailyLife,
      RevelationQuestionCategory.coreValues => l10n.revelationCategoryValues,
      RevelationQuestionCategory.communication =>
        l10n.revelationCategoryCommunication,
      RevelationQuestionCategory.relationshipVision =>
        l10n.revelationCategoryRelationshipVision,
      RevelationQuestionCategory.faithAndMeaning =>
        l10n.revelationCategoryFaithAndMeaning,
      RevelationQuestionCategory.futurePlans =>
        l10n.revelationCategoryFuturePlans,
      RevelationQuestionCategory.humorAndFun =>
        l10n.journeyCategoryHumorAndFun,
      RevelationQuestionCategory.scenariosAndDilemmas =>
        l10n.journeyCategoryScenariosAndDilemmas,
      RevelationQuestionCategory.unknown => l10n.revelationCategoryGeneral,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(revelationNotifierProvider);
    final notifier = ref.read(revelationNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: OanyehColors.nuit,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: OanyehColors.immersiveGradient,
        ),
        child: SafeArea(
          child: _buildBody(context, l10n, theme, state, notifier),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
    RevelationState state,
    RevelationNotifier notifier,
  ) {
    final normalizedTier = RevelationPolicy.clampTierNumber(widget.tierNumber);
    final isContextMismatch =
        state.journeyId != widget.journeyId || state.tierNumber != normalizedTier;
    final totalTiers = isContextMismatch
        ? RevelationPolicy.maxTierNumber
        : (state.revelation?.totalTiers ?? RevelationPolicy.maxTierNumber);
    final displayTierNumber = isContextMismatch
        ? normalizedTier
        : (state.revelation?.tierNumber ?? normalizedTier);

    final shouldShowFullScreenLoader =
        state.status == RevelationLoadStatus.initial ||
            isContextMismatch ||
            (state.isLoading && state.revelation == null);

    if (shouldShowFullScreenLoader) {
      return Column(
        children: <Widget>[
          _TopNavBar(
            tierLabel: l10n.revelationTierLabel(displayTierNumber, totalTiers),
            onBack: _navigateBack,
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (widget.animateAmbient)
                    const LoadingDots(color: OanyehColors.orDoux)
                  else
                    const Icon(
                      Icons.hourglass_top_rounded,
                      size: 24,
                      color: OanyehColors.orDoux,
                    ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.commonLoading,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.rose,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    if (state.status == RevelationLoadStatus.notRevealed) {
      return Column(
        children: <Widget>[
          _TopNavBar(
            tierLabel: l10n.revelationTierLabel(widget.tierNumber, totalTiers),
            onBack: _navigateBackToTier,
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: _DarkStatusCard(
                  icon: Icons.lock_outline_rounded,
                  title: l10n.revelationNotRevealedTitle,
                  body: state.failure != null
                      ? state.failure!.toLocalizedMessage(l10n)
                      : l10n.revelationNotRevealedBody,
                  buttonKey: RevelationPage.backToTierButtonKey,
                  buttonLabel: l10n.revelationBackToCurrentTierAction,
                  onPressed: _navigateBackToTier,
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (state.status == RevelationLoadStatus.error ||
        state.revelation == null) {
      return Column(
        children: <Widget>[
          _TopNavBar(
            tierLabel: l10n.revelationTierLabel(widget.tierNumber, totalTiers),
            onBack: _navigateBack,
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: _DarkStatusCard(
                  icon: Icons.cloud_off_rounded,
                  title: l10n.revelationLoadErrorTitle,
                  body: state.failure != null
                      ? state.failure!.toLocalizedMessage(l10n)
                      : l10n.errorInternal,
                  buttonKey: RevelationPage.retryButtonKey,
                  buttonLabel: l10n.commonRetry,
                  onPressed: _load,
                ),
              ),
            ),
          ),
        ],
      );
    }

    final revelation = state.revelation!;
    final summary = state.summary;
    final myRawName = state.participants?.myDisplayName?.trim() ?? '';
    final partnerRawName = state.participants?.partnerDisplayName?.trim() ?? '';
    final myLabel =
        myRawName.isNotEmpty ? myRawName : l10n.revelationMySelfFallbackName;
    final partnerLabel = partnerRawName.isNotEmpty
        ? partnerRawName
        : l10n.revelationPartnerFallbackName;

    return RefreshIndicator(
      color: OanyehColors.orDoux,
      backgroundColor: OanyehColors.nuit,
      onRefresh: _load,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _TopNavBar(
              tierLabel: l10n.revelationTierLabel(
                revelation.tierNumber,
                revelation.totalTiers,
              ),
              onBack: _navigateBack,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.revelationScreenEyebrow,
              style: theme.textTheme.labelMedium?.copyWith(
                color: OanyehColors.orDoux,
                letterSpacing: 1.8,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 16),
            if (state.isJourneyClosed) ...<Widget>[
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.nuit.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: OanyehColors.rose.withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    const Icon(
                      Icons.info_outline_rounded,
                      color: OanyehColors.rose,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        l10n.revelationClosedBanner,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: OanyehColors.rose,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
            if (revelation.items.isEmpty) ...<Widget>[
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: OanyehColors.nuit.withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: OanyehColors.rose.withValues(alpha: 0.25),
                  ),
                ),
                child: Text(
                  l10n.revelationEmptyItemsMessage,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.rose,
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ] else ...<Widget>[
              for (var i = 0; i < revelation.items.length; i++) ...<Widget>[
                _RevealedPairBlock(
                  index: i,
                  total: revelation.items.length,
                  pair: revelation.items[i],
                  categoryLabel: _categoryLabel(
                    l10n,
                    revelation.items[i].category,
                  ),
                  myLabel: myLabel,
                  partnerLabel: partnerLabel,
                  animateEntrance: widget.animateAmbient,
                ),
                const SizedBox(height: 22),
              ],
            ],
            ConvergenceRingCard(
              summary: summary,
              isRefreshing: state.isRefreshingSummary,
              summaryFailure: state.summaryFailure,
              animateRing: widget.animateAmbient,
              onRefresh: () => notifier.refreshSummary(),
            ),
            if (summary != null &&
                summary.status == RevelationSummaryStatus.ready &&
                state.summaryFailure == null &&
                (summary.topicsToExplore.isNotEmpty ||
                    summary.suggestedIcebreakers.isNotEmpty)) ...<Widget>[
              const SizedBox(height: 22),
              ExploreTopicsSection(
                topicsToExplore: summary.topicsToExplore,
                suggestedIcebreakers: summary.suggestedIcebreakers,
              ),
            ],
            const SizedBox(height: 26),
            if (state.isFinalTierCompleted) ...<Widget>[
              Container(
                key: RevelationPage.journeyCompletedCardKey,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: OanyehColors.nuit.withValues(alpha: 0.78),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: OanyehColors.orDoux.withValues(alpha: 0.55),
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: OanyehColors.orDoux,
                      size: 26,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.revelationJourneyCompletedTitle,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: OanyehColors.creme,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.revelationJourneyCompletedBody(
                        revelation.totalTiers,
                      ),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: OanyehColors.rose,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              OanyehButton(
                key: RevelationPage.nextTierButtonKey,
                label: l10n.revelationBackToJourneyAction,
                variant: OanyehButtonVariant.inverted,
                onPressed: () =>
                    context.go(AppRoutes.journeyPath(widget.journeyId)),
              ),
            ] else ...<Widget>[
              OanyehButton(
                key: RevelationPage.nextTierButtonKey,
                label: l10n.revelationNextTierAction(state.nextTierNumber),
                variant: OanyehButtonVariant.inverted,
                onPressed: state.canAdvanceToNextTier
                    ? () => context.go(
                          AppRoutes.journeyTierPath(
                            widget.journeyId,
                            state.nextTierNumber,
                          ),
                        )
                    : null,
              ),
              if (!revelation.nextTierUnlocked) ...<Widget>[
                const SizedBox(height: 8),
                Text(
                  l10n.revelationNextTierLockedHint,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: OanyehColors.rose.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: 12),
                OanyehButton(
                  label: l10n.revelationOpenChatAction,
                  variant: OanyehButtonVariant.outlined,
                  onPressed: () => context.go(AppRoutes.conversations),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}

class _TopNavBar extends StatelessWidget {
  const _TopNavBar({
    required this.tierLabel,
    required this.onBack,
  });

  final String tierLabel;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          InkWell(
            key: RevelationPage.backButtonKey,
            onTap: onBack,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Icon(
                    Icons.chevron_left_rounded,
                    size: 20,
                    color: OanyehColors.rose,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    l10n.commonBack,
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: OanyehColors.rose,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Text(
            tierLabel,
            style: theme.textTheme.titleSmall?.copyWith(
              color: OanyehColors.creme,
            ),
          ),
        ],
      ),
    );
  }
}

class _RevealedPairBlock extends StatelessWidget {
  const _RevealedPairBlock({
    required this.index,
    required this.total,
    required this.pair,
    required this.categoryLabel,
    required this.myLabel,
    required this.partnerLabel,
    required this.animateEntrance,
  });

  final int index;
  final int total;
  final RevealedQuestionPair pair;
  final String categoryLabel;
  final String myLabel;
  final String partnerLabel;
  final bool animateEntrance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final baseDelayMs = animateEntrance ? index * 140 : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Text(
              categoryLabel,
              style: theme.textTheme.labelSmall?.copyWith(
                color: OanyehColors.orDoux.withValues(alpha: 0.9),
                letterSpacing: 1.2,
              ),
            ),
            Text(
              l10n.revelationQuestionCounter(index + 1, total),
              style: theme.textTheme.labelSmall?.copyWith(
                color: OanyehColors.rose.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          pair.promptText,
          style: OanyehTypography.serif(
            fontSize: 19,
            fontWeight: FontWeight.w500,
            height: 1.32,
            color: OanyehColors.creme,
          ),
        ),
        const SizedBox(height: 14),
        RevelationAnswerCard(
          key: RevelationPage.myCardKey(index),
          participantLabel: myLabel,
          answer: pair.myAnswer,
          tone: RevelationCardTone.creme,
          tiltRadians: -0.015,
          animateEntrance: animateEntrance,
          staggerDelay: Duration(milliseconds: baseDelayMs),
        ),
        const SizedBox(height: 14),
        RevelationAnswerCard(
          key: RevelationPage.partnerCardKey(index),
          participantLabel: partnerLabel,
          answer: pair.partnerAnswer,
          tone: RevelationCardTone.bordeaux,
          tiltRadians: 0.015,
          animateEntrance: animateEntrance,
          staggerDelay: Duration(milliseconds: baseDelayMs + 140),
        ),
      ],
    );
  }
}

class _DarkStatusCard extends StatelessWidget {
  const _DarkStatusCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.buttonKey,
    required this.buttonLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String title;
  final String body;
  final Key buttonKey;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: OanyehColors.nuit.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: OanyehColors.orDoux.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 36, color: OanyehColors.orDoux),
          const SizedBox(height: 14),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              color: OanyehColors.creme,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.rose,
            ),
          ),
          const SizedBox(height: 20),
          OanyehButton(
            key: buttonKey,
            label: buttonLabel,
            variant: OanyehButtonVariant.inverted,
            onPressed: onPressed,
          ),
        ],
      ),
    );
  }
}
