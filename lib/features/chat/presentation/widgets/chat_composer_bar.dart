import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/chat_policy.dart';

/// Bottom message composer bar that enforces `isReadOnly` and 2000-char limit.
class ChatComposerBar extends StatelessWidget {
  const ChatComposerBar({
    required this.controller,
    required this.isReadOnly,
    required this.isSending,
    required this.onChanged,
    required this.onSend,
    this.aiCompanionEnabled = true,
    super.key,
  });

  static const Key inputFieldKey = Key('chat_composer_input');
  static const Key sendButtonKey = Key('chat_composer_send_button');

  final TextEditingController controller;
  final bool isReadOnly;
  final bool isSending;
  final bool aiCompanionEnabled;
  final ValueChanged<String> onChanged;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (BuildContext context, TextEditingValue value, _) {
        final trimmed = value.text.trim();
        final isTooLong = ChatPolicy.isTooLong(value.text);
        final canSend =
            !isReadOnly && !isSending && trimmed.isNotEmpty && !isTooLong;

        return Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
          decoration: const BoxDecoration(
            color: OanyehColors.creme,
            border: Border(top: BorderSide(color: OanyehColors.rose)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                if (isTooLong) ...<Widget>[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      l10n.chatThreadMessageTooLong(ChatPolicy.maxMessageLength),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: OanyehColors.rubis,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    Expanded(
                      child: TextField(
                        key: inputFieldKey,
                        controller: controller,
                        enabled: !isReadOnly,
                        minLines: 1,
                        maxLines: 4,
                        textCapitalization: TextCapitalization.sentences,
                        onChanged: onChanged,
                        decoration: InputDecoration(
                          hintText: isReadOnly
                              ? l10n.chatThreadReadOnlyInputHint
                              : (aiCompanionEnabled
                                  ? l10n.chatThreadInputHintWithAi
                                  : l10n.chatThreadInputHint),
                          filled: true,
                          fillColor: isReadOnly
                              ? OanyehColors.rose.withValues(alpha: 0.25)
                              : OanyehColors.white,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 50,
                      height: 50,
                      child: IconButton.filled(
                        key: sendButtonKey,
                        tooltip: l10n.chatThreadSendTooltip,
                        onPressed: canSend ? onSend : null,
                        style: IconButton.styleFrom(
                          backgroundColor: OanyehColors.rubis,
                          foregroundColor: OanyehColors.creme,
                          disabledBackgroundColor:
                              OanyehColors.rose.withValues(alpha: 0.55),
                          disabledForegroundColor:
                              OanyehColors.nuit.withValues(alpha: 0.4),
                        ),
                        icon: isSending
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: OanyehColors.creme,
                                ),
                              )
                            : const Icon(Icons.send_rounded),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
