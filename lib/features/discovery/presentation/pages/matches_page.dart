import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_policy.dart';
import '../../domain/entities/match_entities.dart';
import '../providers/discovery_notifier.dart';
import '../widgets/discovery_feedback_banner.dart';
import '../widgets/incoming_interest_card.dart';
import '../widgets/match_card.dart';
import '../widgets/mutual_match_modal.dart';

/// Active matches list with navigation to journey (F4), chat (F6), and unmatch
/// confirmation dialog.
class MatchesPage extends ConsumerStatefulWidget {
  const MatchesPage({super.key});

  static const Key backToDiscoveryButtonKey =
      Key('matches_back_to_discovery_button');
  static const Key emptyDiscoverButtonKey =
      Key('matches_empty_discover_button');
  static const Key retryButtonKey = Key('matches_retry_button');
  static const Key loadMoreButtonKey = Key('matches_load_more_button');
  static const Key unmatchConfirmButtonKey =
      Key('matches_unmatch_confirm_button');
  static const Key unmatchCancelButtonKey =
      Key('matches_unmatch_cancel_button');

  @override
  ConsumerState<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends ConsumerState<MatchesPage> {
  bool _isShowingMatchModal = false;

  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (mounted) {
        return ref.read(discoveryNotifierProvider.notifier).loadMatches();
      }
      return Future<void>.value();
    });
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
            animateRings: false,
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

  DiscoveryMatchMode _resolveIncomingResponseMode(
    DiscoveryState state,
    IncomingInterestItem interest,
  ) {
    if (interest.mode != DiscoveryMatchMode.unknown) {
      return interest.mode;
    }
    return DiscoveryPolicy.defaultModeForPair(
      myMode: state.myRelationshipMode,
      partnerMode: interest.profile.relationshipMode,
    );
  }

  Future<void> _confirmAndUnmatch(MatchItem match) async {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: OanyehColors.creme,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
            side: const BorderSide(color: OanyehColors.rose),
          ),
          title: Text(
            l10n.discoveryUnmatchDialogTitle(match.partner.displayName),
            style: theme.textTheme.headlineSmall?.copyWith(
              color: OanyehColors.nuit,
            ),
          ),
          content: Text(
            l10n.discoveryUnmatchDialogBody,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.nuit.withValues(alpha: 0.85),
            ),
          ),
          actions: <Widget>[
            TextButton(
              key: MatchesPage.unmatchCancelButtonKey,
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.commonCancel),
            ),
            ElevatedButton(
              key: MatchesPage.unmatchConfirmButtonKey,
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(0, 42),
                backgroundColor: OanyehColors.rubis,
                foregroundColor: OanyehColors.creme,
              ),
              child: Text(l10n.discoveryUnmatchDialogConfirm),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      await ref.read(discoveryNotifierProvider.notifier).unmatch(match.matchId);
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

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: MatchesPage.backToDiscoveryButtonKey,
          tooltip: l10n.commonBack,
          onPressed: () => context.go(AppRoutes.discovery),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.discoveryMatchesTitle),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          color: OanyehColors.rubis,
          onRefresh: () => notifier.loadMatches(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  l10n.discoveryMatchesSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(height: 16),
                if (state.matchesFailure != null) ...<Widget>[
                  DiscoveryFeedbackBanner(
                    message: state.matchesFailure!.toLocalizedMessage(l10n),
                    tone: DiscoveryBannerTone.error,
                  ),
                  const SizedBox(height: 14),
                ],
                if (state.unmatchSuccess) ...<Widget>[
                  DiscoveryFeedbackBanner(
                    message: l10n.discoveryUnmatchSuccessBanner,
                    tone: DiscoveryBannerTone.success,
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
                if (state.incomingInterests.isNotEmpty) ...<Widget>[
                  Text(
                    l10n.discoveryIncomingInterestsSectionTitle,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: OanyehColors.bordeaux,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.discoveryIncomingInterestsSectionSubtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.nuit.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (var i = 0; i < state.incomingInterests.length; i++) ...<Widget>[
                    IncomingInterestCard(
                      interest: state.incomingInterests[i],
                      referenceLabels: state.referenceLabels,
                      isResponding: state.respondingIncomingUserId ==
                          state.incomingInterests[i].fromUserId,
                      onPass: () {
                        final item = state.incomingInterests[i];
                        unawaited(
                          notifier.respondToIncomingInterest(
                            interest: item,
                            decision: DiscoveryDecisionType.pass,
                            mode: _resolveIncomingResponseMode(state, item),
                          ),
                        );
                      },
                      onAccept: () {
                        final item = state.incomingInterests[i];
                        unawaited(
                          notifier.respondToIncomingInterest(
                            interest: item,
                            decision: DiscoveryDecisionType.interested,
                            mode: _resolveIncomingResponseMode(state, item),
                          ),
                        );
                      },
                    ),
                    if (i < state.incomingInterests.length - 1)
                      const SizedBox(height: 12),
                  ],
                  const SizedBox(height: 22),
                ],
                _buildMatchesBody(context, state, notifier, l10n, theme),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMatchesBody(
    BuildContext context,
    DiscoveryState state,
    DiscoveryNotifier notifier,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    if (state.isLoadingMatches && state.matches.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          children: <Widget>[
            const LoadingDots(color: OanyehColors.bordeaux),
            const SizedBox(height: 16),
            Text(
              l10n.commonLoading,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: OanyehColors.bordeaux,
              ),
            ),
          ],
        ),
      );
    }

    if (state.matchesStatus == DiscoveryLoadStatus.error &&
        state.matches.isEmpty) {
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
              l10n.discoveryMatchesLoadErrorTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            const SizedBox(height: 16),
            OanyehButton(
              key: MatchesPage.retryButtonKey,
              label: l10n.commonRetry,
              onPressed: () => notifier.loadMatches(),
            ),
          ],
        ),
      );
    }

    final activeMatches = state.activeMatches;
    if (activeMatches.isEmpty) {
      if (state.incomingInterests.isNotEmpty) {
        return OutlinedButton(
          key: MatchesPage.emptyDiscoverButtonKey,
          onPressed: () => context.go(AppRoutes.discovery),
          child: Text(l10n.discoveryMatchesDiscoverAction),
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
              Icons.favorite_border_rounded,
              size: 40,
              color: OanyehColors.bordeaux,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.discoveryMatchesEmptyTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.discoveryMatchesEmptyBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: OanyehColors.nuit.withValues(alpha: 0.78),
              ),
            ),
            const SizedBox(height: 18),
            OanyehButton(
              key: MatchesPage.emptyDiscoverButtonKey,
              label: l10n.discoveryMatchesDiscoverAction,
              onPressed: () => context.go(AppRoutes.discovery),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (var i = 0; i < activeMatches.length; i++) ...<Widget>[
          MatchCard(
            match: activeMatches[i],
            isUnmatching: state.unmatchingMatchId == activeMatches[i].matchId,
            onOpenJourney: activeMatches[i].journeyId == null
                ? null
                : () => context.go(
                      AppRoutes.journeyPath(activeMatches[i].journeyId!),
                    ),
            onOpenChat: activeMatches[i].conversationId == null
                ? null
                : () => context.go(
                      AppRoutes.chatThreadPath(
                        activeMatches[i].conversationId!,
                      ),
                    ),
            onUnmatch: () => unawaited(_confirmAndUnmatch(activeMatches[i])),
          ),
          if (i < activeMatches.length - 1) const SizedBox(height: 14),
        ],
        if (state.canLoadMoreMatches) ...<Widget>[
          const SizedBox(height: 16),
          OutlinedButton(
            key: MatchesPage.loadMoreButtonKey,
            onPressed: state.isLoadingMoreMatches
                ? null
                : () => notifier.loadMoreMatches(),
            child: Text(l10n.discoveryLoadMore),
          ),
        ],
      ],
    );
  }
}
