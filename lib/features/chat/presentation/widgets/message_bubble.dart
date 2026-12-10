import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/chat_enums.dart';
import '../../domain/entities/chat_message.dart';

/// Chat message bubble aligned right for the current user (`bordeaux`) and
/// left for the partner (`white` with `rose` border).
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    required this.message,
    required this.isMine,
    this.onRetry,
    super.key,
  });

  final ChatMessage message;
  final bool isMine;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final localTime = message.createdAt.toLocal();
    final hh = localTime.hour.toString().padLeft(2, '0');
    final mm = localTime.minute.toString().padLeft(2, '0');
    final timeText = '$hh:$mm';

    if (message.isAiCompanion) {
      return Align(
        alignment: Alignment.centerLeft,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.84,
          ),
          child: Semantics(
            label: '${l10n.chatAiCompanionLabel}: ${message.body}',
            child: Container(
              key: Key('message_bubble_${message.messageId}'),
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: OanyehColors.creme,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  topRight: Radius.circular(18),
                  bottomLeft: Radius.circular(6),
                  bottomRight: Radius.circular(18),
                ),
                border: Border.all(
                  color: OanyehColors.orDoux,
                  width: 1.3,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Icon(
                        Icons.auto_awesome_rounded,
                        size: 15,
                        color: OanyehColors.bordeaux,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          l10n.chatAiCompanionLabel,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: OanyehColors.bordeaux,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    message.body,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: OanyehColors.nuit,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    timeText,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: OanyehColors.nuit.withValues(alpha: 0.62),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final bubbleColor = isMine
        ? (message.isFailed
            ? OanyehColors.nuit.withValues(alpha: 0.85)
            : OanyehColors.bordeaux)
        : OanyehColors.white;

    final textColor = isMine ? OanyehColors.creme : OanyehColors.nuit;
    final metaColor = isMine
        ? OanyehColors.rose
        : OanyehColors.nuit.withValues(alpha: 0.58);

    final radius = BorderRadius.only(
      topLeft: const Radius.circular(18),
      topRight: const Radius.circular(18),
      bottomLeft: Radius.circular(isMine ? 18 : 4),
      bottomRight: Radius.circular(isMine ? 4 : 18),
    );

    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78,
        ),
        child: Container(
          key: Key('message_bubble_${message.messageId}'),
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: bubbleColor,
            borderRadius: radius,
            border: isMine ? null : Border.all(color: OanyehColors.rose),
          ),
          child: Column(
            crossAxisAlignment:
                isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                message.body,
                style: theme.textTheme.bodyLarge?.copyWith(color: textColor),
              ),
              const SizedBox(height: 4),
              Wrap(
                spacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Text(
                    timeText,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: metaColor,
                    ),
                  ),
                  if (isMine) _buildStatusBadge(theme, l10n, metaColor),
                ],
              ),
              if (isMine && message.isFailed && onRetry != null) ...<Widget>[
                const SizedBox(height: 6),
                InkWell(
                  key: Key(
                    'message_retry_${message.clientMessageId ?? message.messageId}',
                  ),
                  onTap: onRetry,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const Icon(
                        Icons.refresh_rounded,
                        size: 14,
                        color: OanyehColors.orDoux,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        l10n.chatThreadRetrySend,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: OanyehColors.orDoux,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(
    ThemeData theme,
    AppLocalizations l10n,
    Color metaColor,
  ) {
    final (IconData icon, String label, Color color) =
        switch (message.deliveryStatus) {
      ChatDeliveryStatus.sending => (
          Icons.schedule_rounded,
          l10n.chatThreadMessageSending,
          metaColor,
        ),
      ChatDeliveryStatus.failed => (
          Icons.error_outline_rounded,
          l10n.chatThreadMessageFailed,
          OanyehColors.orDoux,
        ),
      ChatDeliveryStatus.sent => message.isRead
          ? (
              Icons.done_all_rounded,
              l10n.chatThreadMessageRead,
              OanyehColors.orDoux,
            )
          : (
              Icons.done_rounded,
              l10n.chatThreadMessageSent,
              metaColor,
            ),
    };

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 3),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(color: color),
        ),
      ],
    );
  }
}
