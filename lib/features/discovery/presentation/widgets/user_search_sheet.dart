import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../core/widgets/oanyeh_avatar.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/discovery_enums.dart';
import '../../domain/entities/discovery_policy.dart';
import '../../domain/entities/match_entities.dart';
import '../providers/discovery_notifier.dart';
import 'discovery_feedback_banner.dart';
import 'match_mode_choice_dialog.dart';

/// Modal bottom sheet enabling direct discovery by pseudo (`displayName`).
class UserSearchSheet extends ConsumerStatefulWidget {
  const UserSearchSheet({super.key});

  static const Key searchInputKey = Key('discovery_search_input');
  static const Key clearSearchKey = Key('discovery_search_clear_button');

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: OanyehColors.creme,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (_) => const UserSearchSheet(),
    );
  }

  @override
  ConsumerState<UserSearchSheet> createState() => _UserSearchSheetState();
}

class _UserSearchSheetState extends ConsumerState<UserSearchSheet> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 320), () {
      if (mounted) {
        unawaited(
          ref.read(discoveryNotifierProvider.notifier).searchProfiles(value),
        );
      }
    });
    setState(() {});
  }

  Future<void> _onActionTap(SearchProfileItem item) async {
    final notifier = ref.read(discoveryNotifierProvider.notifier);
    if (item.alreadyMatched) {
      Navigator.of(context).pop();
      if (item.journeyId != null && item.journeyId!.isNotEmpty) {
        context.go(AppRoutes.journeyPath(item.journeyId!));
      } else {
        context.go(AppRoutes.matches);
      }
      return;
    }

    final myMode = ref.read(discoveryNotifierProvider).myRelationshipMode;
    DiscoveryMatchMode chosenMode;
    if (item.hasIncomingInterest && item.incomingMode != null) {
      chosenMode = item.incomingMode!;
    } else if (DiscoveryPolicy.requiresModeChoiceForPair(
      myMode: myMode,
      partnerMode: item.profile.relationshipMode,
    )) {
      final selected = await MatchModeChoiceDialog.show(
        context,
        partnerName: item.profile.displayName,
      );
      if (selected == null || !mounted) {
        return;
      }
      chosenMode = selected;
    } else {
      chosenMode = DiscoveryPolicy.defaultModeForPair(
        myMode: myMode,
        partnerMode: item.profile.relationshipMode,
      );
    }

    final outcome = await notifier.submitDecisionFromSearch(
      item: item,
      decision: DiscoveryDecisionType.interested,
      mode: chosenMode,
    );

    if (!mounted || outcome == null) {
      return;
    }
    if (outcome.isMutualMatch) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(discoveryNotifierProvider);
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.94,
        builder: (BuildContext context, ScrollController scrollController) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 10),
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: OanyehColors.rose,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.discoverySearchSheetTitle,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: OanyehColors.nuit,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.discoverySearchSheetSubtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: OanyehColors.nuit.withValues(alpha: 0.74),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      key: UserSearchSheet.searchInputKey,
                      controller: _controller,
                      autofocus: true,
                      textInputAction: TextInputAction.search,
                      onChanged: _onQueryChanged,
                      onSubmitted: (String value) {
                        _debounce?.cancel();
                        unawaited(
                          ref
                              .read(discoveryNotifierProvider.notifier)
                              .searchProfiles(value),
                        );
                      },
                      decoration: InputDecoration(
                        hintText: l10n.discoverySearchTriggerHint,
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _controller.text.isEmpty
                            ? null
                            : IconButton(
                                key: UserSearchSheet.clearSearchKey,
                                onPressed: () {
                                  _controller.clear();
                                  _debounce?.cancel();
                                  ref
                                      .read(discoveryNotifierProvider.notifier)
                                      .clearSearch();
                                  setState(() {});
                                },
                                icon: const Icon(Icons.close_rounded),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              if (state.searchFailure != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                  child: DiscoveryFeedbackBanner(
                    message: state.searchFailure!.toLocalizedMessage(l10n),
                    tone: DiscoveryBannerTone.error,
                  ),
                ),
              Expanded(
                child: _buildResultsList(
                  context,
                  scrollController,
                  state,
                  l10n,
                  theme,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildResultsList(
    BuildContext context,
    ScrollController scrollController,
    DiscoveryState state,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    final trimmed = _controller.text.trim();
    if (trimmed.length < 2) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            l10n.discoverySearchMinCharsHint,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.nuit.withValues(alpha: 0.68),
            ),
          ),
        ),
      );
    }

    if (state.isSearching) {
      return const Center(
        child: LoadingDots(color: OanyehColors.bordeaux),
      );
    }

    if (state.searchResults.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const Icon(
                Icons.person_search_rounded,
                size: 42,
                color: OanyehColors.bordeaux,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.discoverySearchEmptyTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: OanyehColors.nuit,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                l10n.discoverySearchEmptyBody,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: OanyehColors.nuit.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      controller: scrollController,
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      itemCount: state.searchResults.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (BuildContext context, int index) {
        final item = state.searchResults[index];
        final profile = item.profile;
        final isSubmitting =
            state.submittingSearchUserId == profile.userId;

        final locationLine = <String>[
          if (profile.city != null && profile.city!.trim().isNotEmpty)
            profile.city!.trim(),
          profile.countryCode.toUpperCase(),
        ].join(', ');

        final buttonLabel = item.alreadyMatched
            ? l10n.discoverySearchActionOpenMatch
            : item.hasIncomingInterest
                ? l10n.discoverySearchActionAcceptMatch
                : item.alreadyDecided
                    ? l10n.discoverySearchAlreadyDecided
                    : l10n.discoverySearchActionSendInterest;

        final canTapAction =
            item.alreadyMatched || (!item.alreadyDecided && !isSubmitting);

        return Container(
          key: Key('search_result_card_${profile.userId}'),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: OanyehColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: item.hasIncomingInterest
                  ? OanyehColors.orDoux
                  : OanyehColors.rose,
              width: item.hasIncomingInterest ? 1.6 : 1.0,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              if (item.hasIncomingInterest && !item.alreadyMatched) ...<Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: OanyehColors.orDoux.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: OanyehColors.orDoux),
                  ),
                  child: Text(
                    l10n.discoveryIncomingInterestBadge,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: OanyehColors.bordeaux,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              Row(
                children: <Widget>[
                  OanyehAvatar(
                    avatarUrl: profile.avatarUrl,
                    initials: profile.initials,
                    radius: 24,
                    borderWidth: 1.4,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          '${profile.displayName}, ${l10n.discoveryAgeLabel(profile.age)}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: OanyehColors.nuit,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          locationLine,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: OanyehColors.nuit.withValues(alpha: 0.72),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OanyehButton(
                key: Key('search_result_action_${profile.userId}'),
                label: buttonLabel,
                isLoading: isSubmitting,
                onPressed: canTapAction ? () => _onActionTap(item) : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
