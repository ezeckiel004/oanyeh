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
import '../../domain/entities/chat_enums.dart';
import '../../domain/entities/chat_message.dart';
import '../../domain/entities/chat_policy.dart';
import '../providers/chat_notifier.dart';
import '../widgets/chat_composer_bar.dart';
import '../widgets/message_bubble.dart';

/// Realtime conversation thread (`/conversations/:conversationId`) with
/// ascending cursor pagination, typing indicator, read receipts, REST fallback,
/// and `isReadOnly` enforcement.
class ChatThreadPage extends ConsumerStatefulWidget {
  const ChatThreadPage({
    required this.conversationId,
    super.key,
  });

  final String conversationId;

  static const Key backButtonKey = Key('chat_thread_back_button');
  static const Key reportButtonKey = Key('chat_thread_report_button');
  static const Key retryLoadButtonKey = Key('chat_thread_retry_load_button');
  static const Key loadOlderButtonKey = Key('chat_thread_load_older_button');
  static const Key readOnlyBannerKey = Key('chat_thread_readonly_banner');
  static const Key typingIndicatorKey = Key('chat_thread_typing_indicator');
  static const Key aiToggleButtonKey = Key('chat_thread_ai_toggle_button');
  static const Key aiThinkingIndicatorKey =
      Key('chat_thread_ai_thinking_indicator');
  static const Key replyPreviewBarKey = Key('chat_thread_reply_preview_bar');
  static const Key cancelReplyButtonKey =
      Key('chat_thread_cancel_reply_button');

  static Key aiPromptChipKey(AiChatPromptType type) =>
      Key('chat_thread_ai_chip_${type.wireName.toLowerCase()}');

  @override
  ConsumerState<ChatThreadPage> createState() => _ChatThreadPageState();
}

class _ChatThreadPageState extends ConsumerState<ChatThreadPage> {
  final TextEditingController _composerController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _messageKeys = <String, GlobalKey>{};
  String? _highlightedMessageId;
  Timer? _highlightTimer;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    Future<void>.microtask(() {
      if (mounted) {
        return ref
            .read(chatNotifierProvider.notifier)
            .openConversation(widget.conversationId);
      }
      return Future<void>.value();
    });
  }

  @override
  void didUpdateWidget(covariant ChatThreadPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.conversationId != widget.conversationId) {
      _composerController.clear();
      Future<void>.microtask(() {
        if (mounted) {
          return ref
              .read(chatNotifierProvider.notifier)
              .openConversation(widget.conversationId);
        }
        return Future<void>.value();
      });
    }
  }

  @override
  void dispose() {
    _highlightTimer?.cancel();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _composerController.dispose();
    super.dispose();
  }

  GlobalKey _keyForMessage(String messageId) =>
      _messageKeys.putIfAbsent(messageId, GlobalKey.new);

  void _jumpToQuotedMessage(String messageId) {
    final targetContext = _messageKeys[messageId]?.currentContext;
    if (targetContext != null) {
      unawaited(
        Scrollable.ensureVisible(
          targetContext,
          duration: const Duration(milliseconds: 280),
          alignment: 0.45,
          curve: Curves.easeOutCubic,
        ),
      );
    }
    _highlightTimer?.cancel();
    setState(() => _highlightedMessageId = messageId);
    _highlightTimer = Timer(const Duration(milliseconds: 1200), () {
      if (mounted) {
        setState(() => _highlightedMessageId = null);
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - 120) {
      final state = ref.read(chatNotifierProvider);
      if (state.hasMoreMessages &&
          !state.isLoadingOlderMessages &&
          state.threadFailure == null) {
        unawaited(ref.read(chatNotifierProvider.notifier).loadOlderMessages());
      }
    }
  }

  Future<void> _handleSend() async {
    final raw = _composerController.text;
    final notifier = ref.read(chatNotifierProvider.notifier);
    final success = await notifier.sendMessage(raw);
    if (success && mounted) {
      _composerController.clear();
    }
  }

  void _handleBack() {
    ref.read(chatNotifierProvider.notifier).closeConversation();
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.conversations);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = ref.watch(chatNotifierProvider);
    final notifier = ref.read(chatNotifierProvider.notifier);

    final partner = state.activeConversation?.partner;
    final title = partner?.displayName ?? l10n.chatThreadDefaultTitle;

    return PopScope(
      onPopInvokedWithResult: (bool didPop, _) {
        if (didPop) {
          notifier.closeConversation();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            key: ChatThreadPage.backButtonKey,
            tooltip: l10n.commonBack,
            onPressed: _handleBack,
            icon: const Icon(Icons.arrow_back_rounded),
          ),
          centerTitle: false,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: OanyehColors.nuit,
                ),
              ),
              _ConnectionStatusSubtitle(status: state.connectionStatus),
            ],
          ),
          actions: <Widget>[
            if (!state.isReadOnly && state.activeConversation != null)
              IconButton(
                key: ChatThreadPage.aiToggleButtonKey,
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                tooltip: state.aiCompanionEnabled
                    ? l10n.chatAiPauseTooltip
                    : l10n.chatAiResumeTooltip,
                onPressed: state.isTogglingAiCompanion
                    ? null
                    : () => unawaited(notifier.toggleAiCompanion()),
                icon: Icon(
                  state.aiCompanionEnabled
                      ? Icons.auto_awesome_rounded
                      : Icons.pause_circle_outline_rounded,
                  color: state.aiCompanionEnabled
                      ? OanyehColors.bordeaux
                      : OanyehColors.nuit.withValues(alpha: 0.6),
                ),
              ),
            if (partner != null)
              IconButton(
                key: ChatThreadPage.reportButtonKey,
                tooltip: l10n.chatThreadReportAction,
                onPressed: () {
                  final latestPartnerMsg = ChatPolicy.latestPartnerMessage(
                    state.messages,
                    currentUserId: state.currentUserId,
                    partnerUserId: partner.userId,
                  );
                  final queryParameters = <String, String>{
                    'reportedUserId': partner.userId,
                    'contextType':
                        latestPartnerMsg != null ? 'CHAT_MESSAGE' : 'PROFILE',
                    if (latestPartnerMsg != null)
                      'contextId': latestPartnerMsg.messageId,
                    'displayName': partner.displayName,
                  };
                  final target = Uri(
                    path: AppRoutes.report,
                    queryParameters: queryParameters,
                  ).toString();
                  unawaited(context.push(target));
                },
                icon: const Icon(Icons.flag_outlined),
              ),
          ],
        ),
        body: Column(
          children: <Widget>[
            if (state.isReadOnly) const _ReadOnlyBanner(),
            if ((state.sendFailure ??
                    (state.messages.isNotEmpty ? state.threadFailure : null)) !=
                null)
              _ThreadInlineErrorBanner(
                message: (state.sendFailure ?? state.threadFailure)!
                    .toLocalizedMessage(l10n),
                onDismiss: notifier.clearFeedback,
              ),
            Expanded(
              child: _buildMessagesArea(context, state, notifier, l10n, theme),
            ),
            if (state.isPartnerTyping && !state.isReadOnly)
              _TypingIndicatorBar(
                partnerName: title,
              ),
            if (state.isAiThinking && !state.isReadOnly)
              const _AiThinkingIndicatorBar(),
            if (!state.isReadOnly)
              _AiCompanionQuickBar(
                aiCompanionEnabled: state.aiCompanionEnabled,
                isAiThinking: state.isAiThinking,
                onPromptSelected: (AiChatPromptType type) =>
                    unawaited(notifier.triggerAiPrompt(type)),
              ),
            if (state.replyingToMessage != null && !state.isReadOnly)
              _ReplyPreviewBar(
                targetMessage: state.replyingToMessage!,
                currentUserId: state.currentUserId,
                partnerName: title,
                onCancel: notifier.cancelReply,
              ),
            ChatComposerBar(
              controller: _composerController,
              isReadOnly: state.isReadOnly,
              isSending: state.isSendingMessage,
              aiCompanionEnabled: state.aiCompanionEnabled,
              onChanged: notifier.onComposerChanged,
              onSend: _handleSend,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessagesArea(
    BuildContext context,
    ChatState state,
    ChatNotifier notifier,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    if (state.isLoadingThread && state.messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const LoadingDots(color: OanyehColors.bordeaux),
            const SizedBox(height: 14),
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

    if (state.threadStatus == ChatLoadStatus.error && state.messages.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: OanyehColors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: OanyehColors.rose),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  l10n.chatThreadLoadErrorTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: OanyehColors.nuit,
                  ),
                ),
                if (state.threadFailure != null) ...<Widget>[
                  const SizedBox(height: 8),
                  Text(
                    state.threadFailure!.toLocalizedMessage(l10n),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.nuit.withValues(alpha: 0.78),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                OanyehButton(
                  key: ChatThreadPage.retryLoadButtonKey,
                  label: l10n.commonRetry,
                  onPressed: () =>
                      notifier.openConversation(widget.conversationId),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (state.messages.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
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
                  Icons.chat_bubble_outline_rounded,
                  size: 36,
                  color: OanyehColors.bordeaux,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.chatThreadEmptyTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: OanyehColors.nuit,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.chatThreadEmptyBody,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.78),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final messages = state.messages;
    final showTopPaginationItem =
        state.hasMoreMessages || state.isLoadingOlderMessages;
    final itemCount = messages.length + (showTopPaginationItem ? 1 : 0);
    final partnerId = state.activeConversation?.partner.userId;
    final partnerName =
        state.activeConversation?.partner.displayName ?? l10n.chatThreadDefaultTitle;

    return ListView.builder(
      controller: _scrollController,
      reverse: true,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      itemCount: itemCount,
      itemBuilder: (BuildContext context, int reverseIndex) {
        if (showTopPaginationItem && reverseIndex == itemCount - 1) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Center(
              child: state.isLoadingOlderMessages
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const LoadingDots(
                            color: OanyehColors.bordeaux,
                            dotSize: 6,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            l10n.chatThreadLoadingOlder,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: OanyehColors.bordeaux,
                            ),
                          ),
                        ],
                      ),
                    )
                  : OutlinedButton.icon(
                      key: ChatThreadPage.loadOlderButtonKey,
                      onPressed: () => notifier.loadOlderMessages(),
                      icon: const Icon(Icons.history_rounded, size: 16),
                      label: Text(l10n.chatThreadLoadOlder),
                    ),
            ),
          );
        }

        final chronologicalIndex = messages.length - 1 - reverseIndex;
        final message = messages[chronologicalIndex];
        final isMine = ChatPolicy.isOwnMessage(
          message: message,
          currentUserId: state.currentUserId,
          partnerUserId: partnerId,
        );

        final previousMessage = chronologicalIndex > 0
            ? messages[chronologicalIndex - 1]
            : null;
        final showDateHeader = previousMessage == null ||
            !_isSameLocalDay(previousMessage.createdAt, message.createdAt);

        final clientId = message.clientMessageId;
        final canReply = !state.isReadOnly &&
            !message.isPending &&
            !message.isFailed &&
            !message.messageId.startsWith('local-');

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (showDateHeader)
              _DateDivider(timestamp: message.createdAt),
            KeyedSubtree(
              key: _keyForMessage(message.messageId),
              child: MessageBubble(
                message: message,
                isMine: isMine,
                currentUserId: state.currentUserId,
                partnerName: partnerName,
                isHighlighted: _highlightedMessageId == message.messageId,
                onRetry: (clientId != null && message.isFailed)
                    ? () => notifier.retryMessage(clientId)
                    : null,
                onReply: canReply ? () => notifier.startReplyTo(message) : null,
                onTapQuotedMessage: _jumpToQuotedMessage,
              ),
            ),
          ],
        );
      },
    );
  }

  static bool _isSameLocalDay(DateTime a, DateTime b) {
    final la = a.toLocal();
    final lb = b.toLocal();
    return la.year == lb.year && la.month == lb.month && la.day == lb.day;
  }
}

class _ConnectionStatusSubtitle extends StatelessWidget {
  const _ConnectionStatusSubtitle({required this.status});

  final ChatConnectionStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final (Color dotColor, String label) = switch (status) {
      ChatConnectionStatus.connected => (
          const Color(0xFF2E7D32),
          l10n.chatThreadStatusConnected,
        ),
      ChatConnectionStatus.connecting => (
          OanyehColors.orDoux,
          l10n.chatThreadStatusConnecting,
        ),
      ChatConnectionStatus.disconnected => (
          OanyehColors.bordeaux,
          l10n.chatThreadStatusReconnecting,
        ),
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
            color: dotColor,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: OanyehColors.nuit.withValues(alpha: 0.7),
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

class _ReadOnlyBanner extends StatelessWidget {
  const _ReadOnlyBanner();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      key: ChatThreadPage.readOnlyBannerKey,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: OanyehColors.nuit,
        border: Border(bottom: BorderSide(color: OanyehColors.orDoux)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(
              Icons.lock_outline_rounded,
              size: 18,
              color: OanyehColors.orDoux,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.chatThreadReadOnlyBannerTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: OanyehColors.creme,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.chatThreadReadOnlyBannerBody,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: OanyehColors.rose,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ReplyPreviewBar extends StatelessWidget {
  const _ReplyPreviewBar({
    required this.targetMessage,
    required this.currentUserId,
    required this.partnerName,
    required this.onCancel,
  });

  final ChatMessage targetMessage;
  final String? currentUserId;
  final String partnerName;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    final String authorLabel;
    if (targetMessage.isAiCompanion) {
      authorLabel = l10n.chatAiCompanionLabel;
    } else if (currentUserId != null &&
        currentUserId!.isNotEmpty &&
        targetMessage.senderId == currentUserId) {
      authorLabel = l10n.chatReplyAuthorYou;
    } else {
      authorLabel = partnerName;
    }

    return Container(
      key: ChatThreadPage.replyPreviewBarKey,
      width: double.infinity,
      color: OanyehColors.creme,
      padding: const EdgeInsets.fromLTRB(14, 8, 10, 4),
      child: Container(
        decoration: BoxDecoration(
          color: OanyehColors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: OanyehColors.rose),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 4,
              height: 46,
              decoration: const BoxDecoration(
                color: OanyehColors.bordeaux,
                borderRadius: BorderRadius.horizontal(left: Radius.circular(11)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      l10n.chatReplyingToAuthor(authorLabel),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: OanyehColors.bordeaux,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      targetMessage.body,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: OanyehColors.nuit.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            IconButton(
              key: ChatThreadPage.cancelReplyButtonKey,
              tooltip: l10n.chatCancelReplyTooltip,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              onPressed: onCancel,
              icon: Icon(
                Icons.close_rounded,
                size: 20,
                color: OanyehColors.nuit.withValues(alpha: 0.72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypingIndicatorBar extends StatelessWidget {
  const _TypingIndicatorBar({required this.partnerName});

  final String partnerName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      key: ChatThreadPage.typingIndicatorKey,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      color: OanyehColors.creme,
      child: Row(
        children: <Widget>[
          const LoadingDots(
            color: OanyehColors.bordeaux,
            dotSize: 5,
            spacing: 4,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.chatThreadTypingIndicator(partnerName),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.bordeaux,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AiThinkingIndicatorBar extends StatelessWidget {
  const _AiThinkingIndicatorBar();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      key: ChatThreadPage.aiThinkingIndicatorKey,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
      color: OanyehColors.creme,
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.auto_awesome_rounded,
            size: 16,
            color: OanyehColors.bordeaux,
          ),
          const SizedBox(width: 8),
          const LoadingDots(
            color: OanyehColors.bordeaux,
            dotSize: 5,
            spacing: 4,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.chatAiThinkingIndicator,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.bordeaux,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AiCompanionQuickBar extends StatelessWidget {
  const _AiCompanionQuickBar({
    required this.aiCompanionEnabled,
    required this.isAiThinking,
    required this.onPromptSelected,
  });

  final bool aiCompanionEnabled;
  final bool isAiThinking;
  final ValueChanged<AiChatPromptType> onPromptSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      color: OanyehColors.creme,
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (!aiCompanionEnabled)
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 4),
              child: Text(
                l10n.chatAiPausedNotice,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: OanyehColors.nuit.withValues(alpha: 0.72),
                ),
              ),
            ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                _AiPromptChip(
                  chipKey:
                      ChatThreadPage.aiPromptChipKey(AiChatPromptType.icebreaker),
                  label: l10n.chatAiQuickIcebreaker,
                  icon: Icons.chat_bubble_outline_rounded,
                  enabled: !isAiThinking,
                  onPressed: () => onPromptSelected(AiChatPromptType.icebreaker),
                ),
                const SizedBox(width: 8),
                _AiPromptChip(
                  chipKey: ChatThreadPage.aiPromptChipKey(
                    AiChatPromptType.funQuestion,
                  ),
                  label: l10n.chatAiQuickFunQuestion,
                  icon: Icons.sentiment_satisfied_alt_rounded,
                  enabled: !isAiThinking,
                  onPressed: () =>
                      onPromptSelected(AiChatPromptType.funQuestion),
                ),
                const SizedBox(width: 8),
                _AiPromptChip(
                  chipKey: ChatThreadPage.aiPromptChipKey(
                    AiChatPromptType.journeyReflect,
                  ),
                  label: l10n.chatAiQuickJourneyReflect,
                  icon: Icons.auto_awesome_rounded,
                  enabled: !isAiThinking,
                  onPressed: () =>
                      onPromptSelected(AiChatPromptType.journeyReflect),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AiPromptChip extends StatelessWidget {
  const _AiPromptChip({
    required this.chipKey,
    required this.label,
    required this.icon,
    required this.enabled,
    required this.onPressed,
  });

  final Key chipKey;
  final String label;
  final IconData icon;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return OutlinedButton.icon(
      key: chipKey,
      onPressed: enabled ? onPressed : null,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(44, 44),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        backgroundColor: OanyehColors.white,
        foregroundColor: OanyehColors.bordeaux,
        side: const BorderSide(color: OanyehColors.orDoux),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
      ),
      icon: Icon(icon, size: 16),
      label: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: OanyehColors.nuit,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _DateDivider extends StatelessWidget {
  const _DateDivider({required this.timestamp});

  final DateTime timestamp;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final local = timestamp.toLocal();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(local.year, local.month, local.day);

    final String label;
    if (target == today) {
      label = l10n.chatThreadTodayLabel;
    } else if (today.difference(target).inDays == 1) {
      label = l10n.chatThreadYesterdayLabel;
    } else {
      final dd = local.day.toString().padLeft(2, '0');
      final mo = local.month.toString().padLeft(2, '0');
      label = '$dd/$mo/${local.year}';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: OanyehColors.rose.withValues(alpha: 0.35),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(
              color: OanyehColors.nuit.withValues(alpha: 0.78),
            ),
          ),
        ),
      ),
    );
  }
}

class _ThreadInlineErrorBanner extends StatelessWidget {
  const _ThreadInlineErrorBanner({
    required this.message,
    required this.onDismiss,
  });

  final String message;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: OanyehColors.rubis.withValues(alpha: 0.1),
      child: Row(
        children: <Widget>[
          const Icon(
            Icons.error_outline_rounded,
            size: 16,
            color: OanyehColors.rubis,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: theme.textTheme.bodySmall?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
          ),
          IconButton(
            onPressed: onDismiss,
            icon: const Icon(Icons.close_rounded, size: 16),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
          ),
        ],
      ),
    );
  }
}
