import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/chat_policy.dart';
import '../../domain/entities/conversation_item.dart';

/// Conversation summary row with partner avatar, last message preview,
/// unread badge, and read-only indicator.
class ConversationTile extends StatelessWidget {
  const ConversationTile({
    required this.conversation,
    required this.currentUserId,
    required this.onTap,
    super.key,
  });

  final ConversationItem conversation;
  final String? currentUserId;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final partner = conversation.partner;
    final lastMsg = conversation.lastMessage;
    final hasUnread = conversation.unreadCount > 0;

    final String preview;
    if (lastMsg == null) {
      preview = l10n.chatConversationsNoMessageYet;
    } else {
      final isOwn = ChatPolicy.isOwnMessage(
        message: lastMsg,
        currentUserId: currentUserId,
        partnerUserId: partner.userId,
      );
      preview = isOwn
          ? l10n.chatConversationsYouPrefix(lastMsg.body)
          : lastMsg.body;
    }

    final timeLabel = _formatTimestamp(
      conversation.lastMessageAt ?? lastMsg?.createdAt,
      l10n,
    );

    final initial = partner.displayName.trim().isEmpty
        ? '?'
        : partner.displayName.trim().substring(0, 1).toUpperCase();

    return Material(
      color: OanyehColors.white,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        key: Key('conversation_tile_${conversation.conversationId}'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: hasUnread ? OanyehColors.rubis : OanyehColors.rose,
              width: hasUnread ? 1.4 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: conversation.isReadOnly
                      ? null
                      : OanyehColors.immersiveGradient,
                  color: conversation.isReadOnly
                      ? OanyehColors.rose.withValues(alpha: 0.45)
                      : null,
                  border: Border.all(
                    color: OanyehColors.orDoux,
                    width: 1.5,
                  ),
                ),
                alignment: Alignment.center,
                child: Text(
                  initial,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: conversation.isReadOnly
                        ? OanyehColors.nuit
                        : OanyehColors.creme,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            partner.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: OanyehColors.nuit,
                              fontWeight: hasUnread
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                            ),
                          ),
                        ),
                        if (timeLabel != null) ...<Widget>[
                          const SizedBox(width: 8),
                          Text(
                            timeLabel,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: hasUnread
                                  ? OanyehColors.rubis
                                  : OanyehColors.nuit.withValues(alpha: 0.55),
                              fontWeight: hasUnread
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            preview,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: lastMsg == null
                                  ? OanyehColors.bordeaux
                                  : OanyehColors.nuit.withValues(
                                      alpha: hasUnread ? 0.92 : 0.72,
                                    ),
                              fontWeight: hasUnread
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              fontStyle: lastMsg == null
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                            ),
                          ),
                        ),
                        if (hasUnread) ...<Widget>[
                          const SizedBox(width: 10),
                          Semantics(
                            label: l10n.chatConversationsUnreadCount(
                              conversation.unreadCount,
                            ),
                            child: Container(
                              key: Key(
                                'conversation_unread_${conversation.conversationId}',
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: OanyehColors.rubis,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                conversation.unreadCount > 99
                                    ? '99+'
                                    : '${conversation.unreadCount}',
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: OanyehColors.creme,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (conversation.isReadOnly) ...<Widget>[
                      const SizedBox(height: 8),
                      Container(
                        key: Key(
                          'conversation_readonly_${conversation.conversationId}',
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: OanyehColors.creme,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: OanyehColors.rose),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            const Icon(
                              Icons.lock_outline_rounded,
                              size: 13,
                              color: OanyehColors.bordeaux,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              l10n.chatConversationsReadOnlyBadge,
                              style: theme.textTheme.labelSmall?.copyWith(
                                color: OanyehColors.bordeaux,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static String? _formatTimestamp(DateTime? timestamp, AppLocalizations l10n) {
    if (timestamp == null) {
      return null;
    }
    final local = timestamp.toLocal();
    final now = DateTime.now();
    final diff = now.difference(local);
    if (diff.inMinutes < 1 && !diff.isNegative) {
      return l10n.chatThreadTimeNow;
    }
    if (diff.inMinutes < 60 && !diff.isNegative) {
      return l10n.chatThreadTimeMinutes(diff.inMinutes);
    }
    final today = DateTime(now.year, now.month, now.day);
    final msgDay = DateTime(local.year, local.month, local.day);
    if (msgDay == today) {
      final hh = local.hour.toString().padLeft(2, '0');
      final mm = local.minute.toString().padLeft(2, '0');
      return '$hh:$mm';
    }
    if (today.difference(msgDay).inDays == 1) {
      return l10n.chatThreadYesterdayLabel;
    }
    final dd = local.day.toString().padLeft(2, '0');
    final mo = local.month.toString().padLeft(2, '0');
    return '$dd/$mo';
  }
}
