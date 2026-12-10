import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/journey_enums.dart';
import '../providers/journey_notifier.dart';
import '../widgets/daily_limit_banner_card.dart';
import '../widgets/journey_duo_header.dart';
import '../widgets/journey_feedback_banner.dart';
import '../widgets/journey_question_card.dart';
import '../widgets/partner_waiting_banner.dart';
import '../widgets/tier_progress_path.dart';

/// Main F4 Journey screen faithful to `OANYEH_design.png` Screen 2:
/// cream background `#F7EEE6`, duo avatars, animated 5-tier path, Serif
/// question card with ruby `#9B111E` option fill, real-time waiting banner,
/// and automatic redirect to F5 revelation on `justRevealed` or
/// `journey.tier_revealed`.
class JourneyPage extends ConsumerStatefulWidget {
  const JourneyPage({
    required this.journeyId,
    this.initialTierNumber,
    this.animateAmbient = true,
    super.key,
  });

  final String journeyId;
  final int? initialTierNumber;
  final bool animateAmbient;

  static const Key retryButtonKey = Key('journey_retry_button');
  static const Key viewRevelationButtonKey =
      Key('journey_view_revelation_button');

  @override
  ConsumerState<JourneyPage> createState() => _JourneyPageState();
}

class _JourneyPageState extends ConsumerState<JourneyPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(_load);
  }

  @override
  void didUpdateWidget(covariant JourneyPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.journeyId != widget.journeyId ||
        oldWidget.initialTierNumber != widget.initialTierNumber) {
      Future<void>.microtask(_load);
    }
  }

  Future<void> _load() {
    if (!mounted) {
      return Future<void>.value();
    }
    return ref.read(journeyNotifierProvider.notifier).loadJourney(
          widget.journeyId,
          initialTierNumber: widget.initialTierNumber,
        );
  }

  void _navigateBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.matches);
    }
  }

  String _resolveActionFailureMessage(
    AppLocalizations l10n,
    JourneyState state,
  ) {
    final failure = state.actionFailure!;
    if (failure is ApiFailure &&
        failure.code == ApiErrorCode.tierLocked &&
        state.lockedTierAttempt != null) {
      return l10n.journeyTierLockedBanner(state.lockedTierAttempt!);
    }
    return failure.toLocalizedMessage(l10n);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(journeyNotifierProvider);
    final notifier = ref.read(journeyNotifierProvider.notifier);

    ref.listen<int?>(
      journeyNotifierProvider.select(
        (JourneyState s) => s.pendingRevelationTier,
      ),
      (int? previous, int? next) {
        if (next != null && mounted) {
          notifier.consumePendingRevelationNavigation();
          context.go(AppRoutes.revelationPath(widget.journeyId, next));
        }
      },
    );

    return Scaffold(
      backgroundColor: OanyehColors.creme,
      body: SafeArea(
        child: _buildBody(context, l10n, theme, state, notifier),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    ThemeData theme,
    JourneyState state,
    JourneyNotifier notifier,
  ) {
    if (state.isLoading && state.journey == null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (widget.animateAmbient)
              const LoadingDots(color: OanyehColors.bordeaux)
            else
              const CircularProgressIndicator(color: OanyehColors.bordeaux),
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

    if (state.status == JourneyLoadStatus.error && state.journey == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: OanyehColors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: OanyehColors.rose),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const Icon(
                  Icons.cloud_off_rounded,
                  size: 36,
                  color: OanyehColors.bordeaux,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.journeyLoadErrorTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: OanyehColors.nuit,
                  ),
                ),
                if (state.failure != null) ...<Widget>[
                  const SizedBox(height: 8),
                  Text(
                    state.failure!.toLocalizedMessage(l10n),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.nuit.withValues(alpha: 0.78),
                    ),
                  ),
                ],
                const SizedBox(height: 18),
                OanyehButton(
                  key: JourneyPage.retryButtonKey,
                  label: l10n.commonRetry,
                  onPressed: _load,
                ),
              ],
            ),
          ),
        ),
      );
    }

    final journey = state.journey;
    final activeTier = state.activeTier;
    if (journey == null) {
      return const SizedBox.shrink();
    }

    final displayTierNumber = activeTier?.tierNumber ?? state.selectedTierNumber;
    final currentQuestion = state.currentQuestion;

    return RefreshIndicator(
      color: OanyehColors.rubis,
      onRefresh: _load,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            JourneyDuoHeader(
              partner: journey.partner,
              myIdentity: state.myIdentity,
              tierNumber: displayTierNumber,
              totalTiers: journey.totalTiers,
              mode: journey.mode,
              faithMode: journey.faithMode,
              onBack: _navigateBack,
            ),
            const SizedBox(height: 18),
            TierProgressPath(
              tiers: journey.tiers,
              selectedTierNumber: displayTierNumber,
              animateAmbient: widget.animateAmbient,
              onSelectTier: (int tier) => notifier.selectTier(tier),
            ),
            const SizedBox(height: 18),
            if (state.isLoadingTier)
              const Padding(
                padding: EdgeInsets.only(bottom: 14),
                child: LinearProgressIndicator(
                  color: OanyehColors.rubis,
                  backgroundColor: OanyehColors.rose,
                ),
              ),
            if (state.status == JourneyLoadStatus.error &&
                state.failure != null) ...<Widget>[
              JourneyFeedbackBanner(
                message: state.failure!.toLocalizedMessage(l10n),
                tone: JourneyBannerTone.error,
                actionLabel: l10n.commonRetry,
                onAction: _load,
              ),
              const SizedBox(height: 14),
            ],
            if (journey.dailyLimitReached ||
                (state.actionFailure is ApiFailure &&
                    (state.actionFailure! as ApiFailure).code ==
                        ApiErrorCode.dailyTierLimitReached)) ...<Widget>[
              DailyLimitBannerCard(
                completedTodayCount: journey.dailyTiersCompletedCount,
                dailyLimit: journey.dailyTierLimit,
                nextTierAvailableAt: journey.nextTierAvailableAt,
                onOpenChat: () => context.go(AppRoutes.conversations),
              ),
              const SizedBox(height: 14),
            ],
            if (state.actionFailure != null &&
                !(state.actionFailure is ApiFailure &&
                    (state.actionFailure! as ApiFailure).code ==
                        ApiErrorCode.dailyTierLimitReached)) ...<Widget>[
              JourneyFeedbackBanner(
                message: _resolveActionFailureMessage(l10n, state),
                tone: JourneyBannerTone.error,
              ),
              const SizedBox(height: 14),
            ],
            if (state.answerSubmittedBanner) ...<Widget>[
              JourneyFeedbackBanner(
                message: l10n.journeyAnswerSavedBanner,
                tone: JourneyBannerTone.success,
              ),
              const SizedBox(height: 14),
            ],
            if (journey.status == JourneyStatus.unmatched) ...<Widget>[
              JourneyFeedbackBanner(
                message: l10n.journeyClosedUnmatchedBanner,
                tone: JourneyBannerTone.error,
              ),
              const SizedBox(height: 14),
            ] else if (journey.status == JourneyStatus.blocked) ...<Widget>[
              JourneyFeedbackBanner(
                message: l10n.journeyClosedBlockedBanner,
                tone: JourneyBannerTone.error,
              ),
              const SizedBox(height: 14),
            ],
            if (journey.status == JourneyStatus.completed) ...<Widget>[
              JourneyFeedbackBanner(
                message: l10n.journeyCompletedAllTiersBanner,
                tone: JourneyBannerTone.info,
              ),
              const SizedBox(height: 14),
            ],
            if (activeTier != null &&
                (activeTier.isRevealed ||
                    activeTier.status == TierStatus.completed)) ...<Widget>[
              JourneyFeedbackBanner(
                message: l10n.journeyTierCompletedBanner,
                tone: JourneyBannerTone.success,
                actionLabel: l10n.journeyViewRevelationAction,
                onAction: () => context.go(
                  AppRoutes.revelationPath(
                    journey.journeyId,
                    activeTier.tierNumber,
                  ),
                ),
              ),
              const SizedBox(height: 14),
            ],
            if (currentQuestion != null && activeTier != null)
              JourneyQuestionCard(
                question: currentQuestion,
                questionIndex: state.currentQuestionIndex,
                totalQuestions: activeTier.questions.length,
                allQuestions: activeTier.questions,
                tierStatus: activeTier.status,
                isJourneyClosed: state.isJourneyClosed,
                selectedOptionKey: state.selectedOptionKey,
                noteDraft: state.noteDraft,
                canSubmit: state.canSubmitCurrentAnswer,
                isSubmitting: state.isSubmittingAnswer,
                hasNextUnanswered: state.hasNextUnansweredQuestion,
                onSelectOption: notifier.selectOption,
                onNoteChanged: notifier.updateNoteDraft,
                onSubmit: () => notifier.submitCurrentAnswer(),
                onSelectQuestionIndex: notifier.selectQuestionIndex,
                onPreviousQuestion: notifier.previousQuestion,
                onNextQuestion: notifier.nextQuestion,
                onNextUnanswered: notifier.goToNextUnansweredQuestion,
              )
            else if (activeTier != null) ...<Widget>[
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: OanyehColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: OanyehColors.rose),
                ),
                child: Text(
                  l10n.journeyEmptyQuestionsTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.nuit,
                  ),
                ),
              ),
            ],
            if (state.isWaitingForPartner && activeTier != null) ...<Widget>[
              const SizedBox(height: 20),
              PartnerWaitingBanner(
                partnerName: journey.partner.displayName,
                myAnsweredCount: activeTier.myAnsweredCount,
                partnerAnsweredCount: activeTier.partnerAnsweredCount,
                totalQuestions: activeTier.totalQuestions,
                animateDots: widget.animateAmbient,
              ),
            ] else if (activeTier != null &&
                (activeTier.isRevealed ||
                    activeTier.status == TierStatus.completed)) ...<Widget>[
              const SizedBox(height: 20),
              OanyehButton(
                key: JourneyPage.viewRevelationButtonKey,
                label: l10n.journeyViewRevelationAction,
                onPressed: () => context.go(
                  AppRoutes.revelationPath(
                    journey.journeyId,
                    activeTier.tierNumber,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
