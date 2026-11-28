import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/loading_dots.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/blocked_user.dart';
import '../providers/safety_notifier.dart';
import '../widgets/safety_feedback_banner.dart';
import '../widgets/safety_section_card.dart';

/// Screen displaying blocked users (`GET /blocks`) with unblock support (`DELETE /blocks/{id}`).
class BlockedUsersPage extends ConsumerStatefulWidget {
  const BlockedUsersPage({super.key});

  static const Key retryButtonKey = Key('safety_blocked_retry_button');
  static const Key unblockConfirmButtonKey =
      Key('safety_blocked_unblock_confirm_button');
  static const Key unblockCancelButtonKey =
      Key('safety_blocked_unblock_cancel_button');

  static Key unblockButtonKey(String userId) =>
      Key('safety_unblock_$userId');

  @override
  ConsumerState<BlockedUsersPage> createState() => _BlockedUsersPageState();
}

class _BlockedUsersPageState extends ConsumerState<BlockedUsersPage> {
  @override
  void initState() {
    super.initState();
    unawaited(
      Future<void>.microtask(() {
        if (mounted) {
          return ref.read(safetyNotifierProvider.notifier).loadBlockedUsers();
        }
        return Future<void>.value();
      }),
    );
  }

  Future<void> _confirmAndUnblock(BlockedUser user) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.safetyBlockedUnblockDialogTitle(user.displayName)),
          content: Text(l10n.safetyBlockedUnblockDialogBody),
          actions: <Widget>[
            TextButton(
              key: BlockedUsersPage.unblockCancelButtonKey,
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.commonCancel),
            ),
            ElevatedButton(
              key: BlockedUsersPage.unblockConfirmButtonKey,
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.safetyBlockedUnblockAction),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      await ref
          .read(safetyNotifierProvider.notifier)
          .unblockUser(user.blockedUserId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final safetyState = ref.watch(safetyNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.safetyBlockedTitle),
      ),
      body: SafeArea(
        child: switch (safetyState.blockedUsersStatus) {
          SafetyLoadStatus.initial || SafetyLoadStatus.loading => Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const LoadingDots(color: OanyehColors.bordeaux, dotSize: 10),
                  const SizedBox(height: 14),
                  Text(
                    l10n.commonLoading,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.bordeaux,
                    ),
                  ),
                ],
              ),
            ),
          SafetyLoadStatus.error when safetyState.blockedUsers.isEmpty =>
            Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      l10n.safetyBlockedLoadErrorTitle,
                      style: theme.textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 14),
                    if (safetyState.blockedUsersFailure != null)
                      SafetyFeedbackBanner(
                        message: safetyState.blockedUsersFailure!
                            .toLocalizedMessage(l10n),
                        tone: SafetyBannerTone.error,
                      ),
                    const SizedBox(height: 20),
                    OanyehButton(
                      key: BlockedUsersPage.retryButtonKey,
                      label: l10n.commonRetry,
                      onPressed: () => ref
                          .read(safetyNotifierProvider.notifier)
                          .loadBlockedUsers(),
                    ),
                  ],
                ),
              ),
            ),
          SafetyLoadStatus.ready || SafetyLoadStatus.error =>
            SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    l10n.safetyBlockedSubtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.bordeaux,
                    ),
                  ),
                  if (safetyState.blockedUsersFailure != null) ...<Widget>[
                    const SizedBox(height: 16),
                    SafetyFeedbackBanner(
                      message: safetyState.blockedUsersFailure!
                          .toLocalizedMessage(l10n),
                      tone: SafetyBannerTone.error,
                    ),
                  ],
                  if (safetyState.feedback ==
                      SafetyFeedback.unblocked) ...<Widget>[
                    const SizedBox(height: 16),
                    SafetyFeedbackBanner(
                      message: l10n.safetyBlockedUnblockedBanner,
                      tone: SafetyBannerTone.success,
                    ),
                  ],
                  const SizedBox(height: 18),
                  if (safetyState.blockedUsers.isEmpty)
                    SafetySectionCard(
                      title: l10n.safetyBlockedEmptyTitle,
                      trailing: const Icon(
                        Icons.verified_outlined,
                        color: OanyehColors.orDoux,
                      ),
                      child: Text(
                        l10n.safetyBlockedEmptyBody,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: OanyehColors.nuit,
                        ),
                      ),
                    )
                  else
                    Column(
                      children: safetyState.blockedUsers.map((BlockedUser user) {
                        final isUnblocking = safetyState.unblockingUserIds
                            .contains(user.blockedUserId);
                        final formattedDate = user.createdAt
                            .toUtc()
                            .toIso8601String()
                            .split('T')
                            .first;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Material(
                            color: OanyehColors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                              side: const BorderSide(color: OanyehColors.rose),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              child: Row(
                                children: <Widget>[
                                  CircleAvatar(
                                    backgroundColor: OanyehColors.bordeaux,
                                    foregroundColor: OanyehColors.creme,
                                    child: Text(
                                      user.displayName.isEmpty
                                          ? '?'
                                          : user.displayName[0].toUpperCase(),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text(
                                          user.displayName,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                            color: OanyehColors.nuit,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          l10n.safetyBlockedSinceLabel(
                                            formattedDate,
                                          ),
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                            color: OanyehColors.bordeaux,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  TextButton(
                                    key: BlockedUsersPage.unblockButtonKey(
                                      user.blockedUserId,
                                    ),
                                    onPressed: isUnblocking
                                        ? null
                                        : () => _confirmAndUnblock(user),
                                    child: isUnblocking
                                        ? const SizedBox(
                                            width: 16,
                                            height: 16,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          )
                                        : Text(l10n.safetyBlockedUnblockAction),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                ],
              ),
            ),
        },
      ),
    );
  }
}
