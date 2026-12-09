import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/chat_notifier.dart';
import '../widgets/conversation_tile.dart';

/// Paginated list of active/closed duo conversations (`/conversations`).
class ConversationsPage extends ConsumerStatefulWidget {
  const ConversationsPage({super.key});

  static const Key backToDiscoveryButtonKey =
      Key('conversations_back_to_discovery_button');
  static const Key matchesNavButtonKey = Key('conversations_matches_button');
  static const Key safetyNavButtonKey = Key('conversations_safety_button');
  static const Key retryButtonKey = Key('conversations_retry_button');
  static const Key emptyDiscoverButtonKey =
      Key('conversations_empty_discover_button');
  static const Key loadMoreButtonKey = Key('conversations_load_more_button');

  @override
  ConsumerState<ConversationsPage> createState() => _ConversationsPageState();
}

class _ConversationsPageState extends ConsumerState<ConversationsPage> {
  @override
  void initState() {
    super.initState();
    Future<void>.microtask(() {
      if (mounted) {
        return ref.read(chatNotifierProvider.notifier).loadConversations();
      }
      return Future<void>.value();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(chatNotifierProvider);
    final notifier = ref.read(chatNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          key: ConversationsPage.backToDiscoveryButtonKey,
          tooltip: l10n.chatNavBackToDiscoveryTooltip,
          onPressed: () => context.go(AppRoutes.discovery),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(l10n.chatConversationsTitle),
        actions: <Widget>[
          IconButton(
            key: ConversationsPage.matchesNavButtonKey,
            tooltip: l10n.chatNavMatchesTooltip,
            onPressed: () => context.go(AppRoutes.matches),
            icon: const Icon(Icons.favorite_outline_rounded),
          ),
          IconButton(
            key: ConversationsPage.safetyNavButtonKey,
            tooltip: l10n.chatNavSafetyTooltip,
            onPressed: () => context.go(AppRoutes.safety),
            icon: const Icon(Icons.shield_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: RefreshIndicator(
          color: OanyehColors.rubis,
          onRefresh: () => notifier.loadConversations(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  l10n.chatConversationsSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(height: 16),
                if (state.conversationsFailure != null &&
                    state.conversations.isNotEmpty) ...<Widget>[
                  _ConversationsErrorBanner(
                    message:
                        state.conversationsFailure!.toLocalizedMessage(l10n),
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
    ChatState state,
    ChatNotifier notifier,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    if (state.isLoadingConversations && state.conversations.isEmpty) {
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

    if (state.conversationsStatus == ChatLoadStatus.error &&
        state.conversations.isEmpty) {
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
              l10n.chatConversationsLoadErrorTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            if (state.conversationsFailure != null) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                state.conversationsFailure!.toLocalizedMessage(l10n),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: OanyehColors.nuit.withValues(alpha: 0.75),
                ),
              ),
            ],
            const SizedBox(height: 16),
            OanyehButton(
              key: ConversationsPage.retryButtonKey,
              label: l10n.commonRetry,
              onPressed: () => notifier.loadConversations(),
            ),
          ],
        ),
      );
    }

    if (state.conversations.isEmpty) {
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
              Icons.forum_outlined,
              size: 40,
              color: OanyehColors.bordeaux,
            ),
            const SizedBox(height: 12),
            Text(
              l10n.chatConversationsEmptyTitle,
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.chatConversationsEmptyBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: OanyehColors.nuit.withValues(alpha: 0.78),
              ),
            ),
            const SizedBox(height: 18),
            OanyehButton(
              key: ConversationsPage.emptyDiscoverButtonKey,
              label: l10n.chatConversationsDiscoverAction,
              onPressed: () => context.go(AppRoutes.discovery),
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (var i = 0; i < state.conversations.length; i++) ...<Widget>[
          ConversationTile(
            conversation: state.conversations[i],
            currentUserId: state.currentUserId,
            onTap: () => context.go(
              AppRoutes.chatThreadPath(state.conversations[i].conversationId),
            ),
          ),
          if (i < state.conversations.length - 1) const SizedBox(height: 12),
        ],
        if (state.canLoadMoreConversations) ...<Widget>[
          const SizedBox(height: 16),
          OutlinedButton(
            key: ConversationsPage.loadMoreButtonKey,
            onPressed: state.isLoadingMoreConversations
                ? null
                : () => notifier.loadMoreConversations(),
            child: Text(l10n.chatConversationsLoadMore),
          ),
        ],
      ],
    );
  }
}

class _ConversationsErrorBanner extends StatelessWidget {
  const _ConversationsErrorBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: OanyehColors.rubis.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: OanyehColors.rubis.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.error_outline_rounded,
            size: 18,
            color: OanyehColors.rubis,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
