import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_bottom_nav_bar.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../core/widgets/oanyeh_loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/daily_suggestion.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_policy.dart';
import '../../domain/entities/match_entities.dart';
import '../providers/discovery_notifier.dart';
import '../widgets/daily_quota_reached_view.dart';
import '../widgets/discovery_feedback_banner.dart';
import '../widgets/discovery_quota_header.dart';
import '../widgets/match_mode_choice_dialog.dart';
import '../widgets/mutual_match_modal.dart';
import '../widgets/suggestion_card.dart';
import '../widgets/user_search_sheet.dart';

/// Daily discovery screen with quota counter, D7 location filter, decision
/// actions, "Lenteur voulue" empty state, and mutual match modal (F3).
class DiscoveryPage extends ConsumerStatefulWidget {
  const DiscoveryPage({
    this.animateRings = true,
    super.key,
  });

  final bool animateRings;

  static const Key matchesNavButtonKey = Key('discovery_matches_nav_button');
  static const Key profileNavButtonKey = Key('discovery_profile_nav_button');
  static const Key safetyNavButtonKey = Key('discovery_safety_nav_button');
  static const Key searchTriggerKey = Key('discovery_search_bar_trigger');
  static const Key searchAppBarButtonKey = Key('discovery_search_appbar_button');
  static const Key retryButtonKey = Key('discovery_retry_button');
  static const Key refreshButtonKey = Key('discovery_refresh_button');
  static const Key resetCountryFilterButtonKey =
      Key('discovery_reset_country_filter_button');
  static const Key loadMoreButtonKey = Key('discovery_load_more_button');

  @override
  ConsumerState<DiscoveryPage> createState() => _DiscoveryPageState();
}

class _DiscoveryPageState extends ConsumerState<DiscoveryPage> {
  int? _draftRadiusKm;
  bool _isShowingMatchModal = false;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (mounted) {
        return ref.read(discoveryNotifierProvider.notifier).loadSuggestions();
      }
      return Future<void>.value();
    });
  }

  Future<void> _onInterested(DailySuggestion suggestion) async {
    final myMode = ref.read(discoveryNotifierProvider).myRelationshipMode;
    final partnerMode = suggestion.profile.relationshipMode;
    DiscoveryMatchMode chosenMode;
    if (DiscoveryPolicy.requiresModeChoiceForPair(
      myMode: myMode,
      partnerMode: partnerMode,
    )) {
      final selected = await MatchModeChoiceDialog.show(
        context,
        partnerName: suggestion.profile.displayName,
      );
      if (selected == null || !mounted) {
        return;
      }
      chosenMode = selected;
    } else {
      chosenMode = DiscoveryPolicy.defaultModeForPair(
        myMode: myMode,
        partnerMode: partnerMode,
      );
    }

    await ref.read(discoveryNotifierProvider.notifier).submitDecision(
          suggestion: suggestion,
          decision: DiscoveryDecisionType.interested,
          mode: chosenMode,
        );
  }

  Future<void> _onPass(DailySuggestion suggestion) async {
    final myMode = ref.read(discoveryNotifierProvider).myRelationshipMode;
    final defaultMode = DiscoveryPolicy.defaultModeForPair(
      myMode: myMode,
      partnerMode: suggestion.profile.relationshipMode,
    );
    await ref.read(discoveryNotifierProvider.notifier).submitDecision(
          suggestion: suggestion,
          decision: DiscoveryDecisionType.pass,
          mode: defaultMode,
        );
  }

  Future<void> _showMutualMatchModal(
    MutualMatchCelebration celebration,
  ) async {
    if (_isShowingMatchModal || !mounted) {
      return;
    }
    _isShowingMatchModal = true;
    try {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext dialogContext) {
          return MutualMatchModal(
            celebration: celebration,
            animateRings: widget.animateRings,
            onStartJourney: () {
              ref
                  .read(discoveryNotifierProvider.notifier)
                  .dismissMutualMatch();
              Navigator.of(dialogContext).pop();
              final journeyId = celebration.journeyId;
              context.go(
                journeyId != null && journeyId.isNotEmpty
                    ? AppRoutes.journeyPath(journeyId)
                    : AppRoutes.matches,
              );
            },
            onOpenChat: () {
              ref
                  .read(discoveryNotifierProvider.notifier)
                  .dismissMutualMatch();
              Navigator.of(dialogContext).pop();
              final conversationId = celebration.conversationId;
              context.go(
                conversationId != null && conversationId.isNotEmpty
                    ? AppRoutes.chatThreadPath(conversationId)
                    : AppRoutes.conversations,
              );
            },
            onContinueDiscovery: () {
              ref
                  .read(discoveryNotifierProvider.notifier)
                  .dismissMutualMatch();
              Navigator.of(dialogContext).pop();
            },
          );
        },
      );
    } finally {
      _isShowingMatchModal = false;
      if (mounted &&
          ref.read(discoveryNotifierProvider).mutualMatch == celebration) {
        ref.read(discoveryNotifierProvider.notifier).dismissMutualMatch();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(discoveryNotifierProvider);
    final notifier = ref.read(discoveryNotifierProvider.notifier);

    ref.listen<MutualMatchCelebration?>(
      discoveryNotifierProvider.select((DiscoveryState s) => s.mutualMatch),
      (MutualMatchCelebration? previous, MutualMatchCelebration? next) {
        if (next != null && next != previous) {
          unawaited(_showMutualMatchModal(next));
        }
      },
    );

    final effectiveRadius = _draftRadiusKm ?? state.radiusKm;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.discoveryTitle),
        actions: <Widget>[
          IconButton(
            key: DiscoveryPage.searchAppBarButtonKey,
            tooltip: l10n.discoverySearchSheetTitle,
            onPressed: () => unawaited(UserSearchSheet.show(context)),
            icon: const Icon(Icons.person_search_outlined),
          ),
          IconButton(
            key: DiscoveryPage.safetyNavButtonKey,
            tooltip: l10n.discoveryNavSafetyTooltip,
            onPressed: () => context.push(AppRoutes.safety),
            icon: const Icon(Icons.shield_outlined),
          ),
        ],
      ),
      bottomNavigationBar: OanyehBottomNavBar(
        currentTab: OanyehNavTab.discovery,
        matchesTabKey: DiscoveryPage.matchesNavButtonKey,
        profileTabKey: DiscoveryPage.profileNavButtonKey,
      ),
      body: SafeArea(
        child: RefreshIndicator(
          color: OanyehColors.rubis,
          onRefresh: () => notifier.loadSuggestions(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  l10n.discoverySubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(height: 12),
                InkWell(
                  key: DiscoveryPage.searchTriggerKey,
                  onTap: () => unawaited(UserSearchSheet.show(context)),
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: OanyehColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: OanyehColors.rose),
                    ),
                    child: Row(
                      children: <Widget>[
                        const Icon(
                          Icons.search_rounded,
                          size: 20,
                          color: OanyehColors.bordeaux,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            l10n.discoverySearchTriggerHint,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: OanyehColors.nuit.withValues(alpha: 0.62),
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.tune_rounded,
                          size: 18,
                          color: OanyehColors.bordeaux,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                DiscoveryQuotaHeader(
                  remainingQuota: state.remainingQuota,
                  dailyLimit: state.dailyLimit,
                  locationMode: state.locationMode,
                  radiusKm: effectiveRadius,
                  isBusy: state.isLoadingSuggestions ||
                      state.isLoadingMoreSuggestions ||
                      state.isSubmittingDecision,
                  onLocationModeChanged: (DiscoveryLocationMode mode) {
                    setState(() => _draftRadiusKm = null);
                    unawaited(
                      notifier.setLocationMode(mode, radiusKm: effectiveRadius),
                    );
                  },
                  onRadiusChanged: (int km) {
                    setState(() => _draftRadiusKm = km);
                  },
                  onRadiusChangeEnd: (int km) {
                    setState(() => _draftRadiusKm = null);
                    unawaited(
                      notifier.setLocationMode(
                        DiscoveryLocationMode.radius,
                        radiusKm: km,
                      ),
                    );
                  },
                  onConfigureLocationPressed: () =>
                      context.push(AppRoutes.profile),
                ),
                const SizedBox(height: 16),
                if (state.incomingInterests.isNotEmpty) ...<Widget>[
                  InkWell(
                    key: const Key('discovery_incoming_interests_banner'),
                    onTap: () => context.go(AppRoutes.matches),
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: OanyehColors.orDoux.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: OanyehColors.orDoux,
                          width: 1.4,
                        ),
                      ),
                      child: Row(
                        children: <Widget>[
                          Container(
                            width: 38,
                            height: 38,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: OanyehColors.bordeaux,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.favorite_rounded,
                              color: OanyehColors.creme,
                              size: 18,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  l10n.discoveryIncomingInterestBannerTitle(
                                    state.incomingInterests.length,
                                  ),
                                  style: theme.textTheme.titleSmall?.copyWith(
                                    color: OanyehColors.nuit,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.discoveryIncomingInterestBannerSubtitle,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: OanyehColors.nuit.withValues(
                                      alpha: 0.78,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            l10n.discoveryIncomingInterestBannerAction,
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: OanyehColors.bordeaux,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 14,
                            color: OanyehColors.bordeaux,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                if (state.failure != null) ...<Widget>[
                  DiscoveryFeedbackBanner(
                    message: state.failure!.toLocalizedMessage(l10n),
                    tone: DiscoveryBannerTone.error,
                  ),
                  const SizedBox(height: 14),
                ],
                if (state.decisionFeedback != null) ...<Widget>[
                  DiscoveryFeedbackBanner(
                    message: state.decisionFeedback ==
                            DiscoveryDecisionFeedbackKind.passed
                        ? l10n.discoveryDecisionPassBanner
                        : l10n.discoveryDecisionInterestedBanner(
                            state.decisionFeedbackPartnerName ?? '',
                          ),
                    tone: state.decisionFeedback ==
                            DiscoveryDecisionFeedbackKind.passed
                        ? DiscoveryBannerTone.info
                        : DiscoveryBannerTone.success,
                  ),
                  const SizedBox(height: 14),
                ],
                _buildBody(context, state, notifier, l10n, theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    DiscoveryState state,
    DiscoveryNotifier notifier,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    if (state.isLoadingSuggestions && state.suggestions.isEmpty) {
      return const Center(child: OanyehLoadingView());
    }

    if (state.status == DiscoveryLoadStatus.error && state.suggestions.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: OanyehColors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: OanyehColors.rose),
        ),
        child: Column(
          children: <Widget>[
            Text(
              l10n.discoveryErrorLoadTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            const SizedBox(height: 16),
            OanyehButton(
              key: DiscoveryPage.retryButtonKey,
              label: l10n.commonRetry,
              onPressed: () => notifier.loadSuggestions(),
            ),
          ],
        ),
      );
    }

    if (state.isQuotaReached) {
      return DailyQuotaReachedView(
        dailyLimit: state.dailyLimit,
        animateRings: widget.animateRings,
        onViewMatches: () => context.go(AppRoutes.matches),
      );
    }

    final current = state.currentSuggestion;
    if (current == null) {
      if (state.canLoadMoreSuggestions) {
        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: OanyehColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: OanyehColors.rose),
          ),
          child: OanyehButton(
            key: DiscoveryPage.loadMoreButtonKey,
            label: l10n.discoveryLoadMore,
            isLoading: state.isLoadingMoreSuggestions,
            onPressed: () => notifier.loadMoreSuggestions(),
          ),
        );
      }
      return Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: OanyehColors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: OanyehColors.rose),
        ),
        child: Column(
          children: <Widget>[
            const Icon(
              Icons.explore_outlined,
              size: 40,
              color: OanyehColors.bordeaux,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.discoveryEmptySuggestionsTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.discoveryEmptySuggestionsBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: OanyehColors.nuit.withValues(alpha: 0.78),
              ),
            ),
            const SizedBox(height: 18),
            if (state.locationMode == DiscoveryLocationMode.radius) ...<Widget>[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  key: DiscoveryPage.resetCountryFilterButtonKey,
                  onPressed: () => notifier.setLocationMode(
                    DiscoveryLocationMode.country,
                  ),
                  child: Text(l10n.discoveryResetCountryFilter),
                ),
              ),
              const SizedBox(height: 10),
            ],
            OanyehButton(
              key: DiscoveryPage.refreshButtonKey,
              label: l10n.discoveryRefreshAction,
              onPressed: () => notifier.loadSuggestions(),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        SuggestionCard(
          suggestion: current,
          referenceLabels: state.referenceLabels,
          isSubmitting: state.isSubmittingDecision,
          onPass: () => _onPass(current),
          onInterested: () => _onInterested(current),
        ),
        if (state.canLoadMoreSuggestions) ...<Widget>[
          const SizedBox(height: 14),
          OutlinedButton(
            key: DiscoveryPage.loadMoreButtonKey,
            onPressed: state.isLoadingMoreSuggestions
                ? null
                : () => notifier.loadMoreSuggestions(),
            child: Text(l10n.discoveryLoadMore),
          ),
        ],
      ],
    );
  }
}
