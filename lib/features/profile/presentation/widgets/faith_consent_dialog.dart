import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/profile_policy.dart';

const Key faithConsentAcceptButtonKey = Key('faith_consent_accept_button');
const Key faithConsentDeclineButtonKey = Key('faith_consent_decline_button');
const Key faithConsentRevokeConfirmButtonKey =
    Key('faith_consent_revoke_confirm_button');
const Key faithConsentRevokeCancelButtonKey =
    Key('faith_consent_revoke_cancel_button');

/// Explicit RGPD Art. 9 modal required before enabling `WITH_FAITH` (R3 & R4).
Future<bool> showFaithConsentDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext dialogContext) {
      final l10n = AppLocalizations.of(dialogContext);
      final theme = Theme.of(dialogContext);

      return AlertDialog(
        backgroundColor: OanyehColors.creme,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: OanyehColors.orDoux, width: 1.2),
        ),
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: OanyehColors.orDoux.withValues(alpha: 0.22),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.verified_user_outlined,
                color: OanyehColors.bordeaux,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                l10n.profileFaithModalTitle,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: OanyehColors.nuit,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l10n.profileFaithModalBody,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: OanyehColors.rose.withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                l10n.profileFaithModalVersion(
                  ProfilePolicy.currentPolicyVersion,
                ),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: OanyehColors.bordeaux,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              OanyehButton(
                key: faithConsentAcceptButtonKey,
                label: l10n.profileFaithModalAccept,
                onPressed: () => Navigator.of(dialogContext).pop(true),
              ),
              const SizedBox(height: 8),
              TextButton(
                key: faithConsentDeclineButtonKey,
                onPressed: () => Navigator.of(dialogContext).pop(false),
                child: Text(
                  l10n.profileFaithModalDecline,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: OanyehColors.bordeaux,
                  ),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
  return result ?? false;
}

/// Confirmation dialog informing clearly that revoking faith consent keeps
/// full access to OANYEH in `WITHOUT_FAITH` mode (R3 & R4).
Future<bool> showFaithConsentRevokeDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (BuildContext dialogContext) {
      final l10n = AppLocalizations.of(dialogContext);
      final theme = Theme.of(dialogContext);

      return AlertDialog(
        backgroundColor: OanyehColors.creme,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: OanyehColors.rose),
        ),
        title: Text(
          l10n.profileFaithRevokeTitle,
          style: theme.textTheme.titleLarge?.copyWith(
            color: OanyehColors.nuit,
          ),
        ),
        content: Text(
          l10n.profileFaithRevokeBody,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: OanyehColors.nuit,
          ),
        ),
        actions: <Widget>[
          TextButton(
            key: faithConsentRevokeCancelButtonKey,
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            key: faithConsentRevokeConfirmButtonKey,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.profileFaithRevokeConfirm),
          ),
        ],
      );
    },
  );
  return result ?? false;
}
