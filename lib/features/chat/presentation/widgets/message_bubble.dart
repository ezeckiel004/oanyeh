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
    this.currentUserId,
    this.partnerName,
    this.isHighlighted = false,
    this.onRetry,
    this.onReply,
    this.onTapQuotedMessage,
    super.key,
  });

  final ChatMessage message;
  final bool isMine;
  final String? currentUserId;
  final String? partnerName;
  final bool isHighlighted;
  final VoidCallback? onRetry;
  final VoidCallback? onReply;
  final ValueChanged<String>? onTapQuotedMessage;

  static Key replyActionKey(String messageId) =>
      Key('message_reply_action_$messageId');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final localTime = message.createdAt.toLocal();
    final hh = localTime.hour.toString().padLeft(2, '0');
    final mm = localTime.minute.toString().padLeft(2, '0');
    final timeText = '$hh:$mm';

    if (message.isAiCompanion) {
      final aiContainer = Container(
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
            color: isHighlighted ? OanyehColors.rubis : OanyehColors.orDoux,
            width: isHighlighted ? 2.0 : 1.3,
          ),
          boxShadow: isHighlighted
              ? <BoxShadow>[
                  BoxShadow(
                    color: OanyehColors.orDoux.withValues(alpha: 0.45),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ]
              : null,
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
            if (message.replyTo != null) ...<Widget>[
              const SizedBox(height: 6),
              _buildQuotedPreview(
                context: context,
                theme: theme,
                l10n: l10n,
                replyTo: message.replyTo!,
                onDarkSurface: false,
              ),
            ],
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
      );
      return _wrapBubbleInteractions(
        context: context,
        l10n: l10n,
        isAlignedRight: false,
        maxWidthFraction: onReply != null ? 0.72 : 0.84,
        child: Semantics(
          label: '${l10n.chatAiCompanionLabel}: ${message.body}',
          child: aiContainer,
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

    final humanBubble = Container(
      key: Key('message_bubble_${message.messageId}'),
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: bubbleColor,
        borderRadius: radius,
        border: isHighlighted
            ? Border.all(
                color: isMine ? OanyehColors.orDoux : OanyehColors.rubis,
                width: 2.0,
              )
            : (isMine ? null : Border.all(color: OanyehColors.rose)),
        boxShadow: isHighlighted
            ? <BoxShadow>[
                BoxShadow(
                  color: OanyehColors.orDoux.withValues(alpha: 0.45),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment:
            isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: <Widget>[
          if (message.replyTo != null) ...<Widget>[
            _buildQuotedPreview(
              context: context,
              theme: theme,
              l10n: l10n,
              replyTo: message.replyTo!,
              onDarkSurface: isMine,
            ),
            const SizedBox(height: 6),
          ],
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
    );

    return _wrapBubbleInteractions(
      context: context,
      l10n: l10n,
      isAlignedRight: isMine,
      maxWidthFraction: onReply != null ? 0.72 : 0.78,
      child: humanBubble,
    );
  }

  Widget _wrapBubbleInteractions({
    required BuildContext context,
    required AppLocalizations l10n,
    required bool isAlignedRight,
    required double maxWidthFraction,
    required Widget child,
  }) {
    final constrainedBubble = ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.sizeOf(context).width * maxWidthFraction,
      ),
      child: onReply == null
          ? child
          : GestureDetector(
              onLongPress: onReply,
              child: child,
            ),
    );

    final Widget rowContent;
    if (onReply == null) {
      rowContent = constrainedBubble;
    } else {
      final replyButton = SizedBox(
        width: 44,
        height: 44,
        child: IconButton(
          key: replyActionKey(message.messageId),
          tooltip: l10n.chatReplyAction,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
          onPressed: onReply,
          icon: Icon(
            Icons.reply_rounded,
            size: 18,
            color: OanyehColors.bordeaux.withValues(alpha: 0.72),
          ),
        ),
      );
      rowContent = Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: isAlignedRight
            ? <Widget>[replyButton, constrainedBubble]
            : <Widget>[constrainedBubble, replyButton],
      );
    }

    final aligned = Align(
      alignment:
          isAlignedRight ? Alignment.centerRight : Alignment.centerLeft,
      child: rowContent,
    );

    if (onReply == null) {
      return aligned;
    }

    return Dismissible(
      key: Key('message_swipe_${message.messageId}'),
      direction: DismissDirection.startToEnd,
      dismissThresholds: const <DismissDirection, double>{
        DismissDirection.startToEnd: 0.16,
      },
      confirmDismiss: (_) async {
        onReply?.call();
        return false;
      },
      background: const Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: EdgeInsets.only(left: 12),
          child: Icon(
            Icons.reply_rounded,
            color: OanyehColors.bordeaux,
            size: 22,
          ),
        ),
      ),
      child: aligned,
    );
  }

  Widget _buildQuotedPreview({
    required BuildContext context,
    required ThemeData theme,
    required AppLocalizations l10n,
    required ChatReplyPreview replyTo,
    required bool onDarkSurface,
  }) {
    final String authorLabel;
    if (replyTo.isAiCompanion) {
      authorLabel = l10n.chatAiCompanionLabel;
    } else if (currentUserId != null &&
        currentUserId!.isNotEmpty &&
        replyTo.senderId == currentUserId) {
      authorLabel = l10n.chatReplyAuthorYou;
    } else {
      authorLabel = (partnerName != null && partnerName!.trim().isNotEmpty)
          ? partnerName!.trim()
          : l10n.chatThreadDefaultTitle;
    }

    final containerColor = onDarkSurface
        ? OanyehColors.nuit.withValues(alpha: 0.34)
        : OanyehColors.creme;
    final barColor = onDarkSurface ? OanyehColors.orDoux : OanyehColors.bordeaux;
    final authorColor =
        onDarkSurface ? OanyehColors.orDoux : OanyehColors.bordeaux;
    final previewTextColor = onDarkSurface
        ? OanyehColors.creme.withValues(alpha: 0.92)
        : OanyehColors.nuit.withValues(alpha: 0.86);

    final content = Container(
      constraints: const BoxConstraints(minHeight: 40),
      padding: const EdgeInsets.fromLTRB(10, 7, 10, 7),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(10),
        border: Border(
          left: BorderSide(color: barColor, width: 3.5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Text(
            authorLabel,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: authorColor,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            replyTo.body,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(
              color: previewTextColor,
              height: 1.25,
            ),
          ),
        ],
      ),
    );

    if (onTapQuotedMessage == null) {
      return content;
    }

    return Semantics(
      button: true,
      label: l10n.chatReplyJumpTooltip,
      child: InkWell(
        onTap: () => onTapQuotedMessage!(replyTo.messageId),
        borderRadius: BorderRadius.circular(10),
        child: content,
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
