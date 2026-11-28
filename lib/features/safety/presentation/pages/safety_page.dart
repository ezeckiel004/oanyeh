import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/safety_notifier.dart';
import '../widgets/safety_export_card.dart';
import '../widgets/safety_feedback_banner.dart';
import '../widgets/safety_section_card.dart';

/// Central Safety & RGPD hub screen (`/safety`).
class SafetyPage extends ConsumerWidget {
  const SafetyPage({super.key});

  static const Key reportNavButtonKey = Key('safety_nav_report_button');
  static const Key blockedNavButtonKey = Key('safety_nav_blocked_button');
  static const Key consentsNavButtonKey = Key('safety_nav_consents_button');
  static const Key deleteNavButtonKey = Key('safety_nav_delete_button');

  Future<void> _pushAndResetFeedback(
    BuildContext context,
    WidgetRef ref,
    String route,
  ) async {
    final notifier = ref.read(safetyNotifierProvider.notifier);
    notifier.clearFeedback();
    await context.push(route);
    if (context.mounted) {
      notifier.clearFeedback();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final safetyState = ref.watch(safetyNotifierProvider);
    final notifier = ref.read(safetyNotifierProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.safetyHubTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.safetyHubSubtitle,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: OanyehColors.bordeaux,
                ),
              ),
              if (safetyState.exportFailure != null) ...<Widget>[
                const SizedBox(height: 16),
                SafetyFeedbackBanner(
                  message: safetyState.exportFailure!.toLocalizedMessage(l10n),
                  tone: SafetyBannerTone.error,
                ),
              ],
              if (safetyState.feedback ==
                  SafetyFeedback.dataExported) ...<Widget>[
                const SizedBox(height: 16),
                SafetyFeedbackBanner(
                  message: l10n.safetyExportGeneratedBanner,
                  tone: SafetyBannerTone.success,
                ),
              ],
              const SizedBox(height: 18),
              SafetySectionCard(
                title: l10n.safetyHubReportTitle,
                subtitle: l10n.safetyHubReportSubtitle,
                trailing: const Icon(
                  Icons.flag_outlined,
                  color: OanyehColors.rubis,
                ),
                child: OutlinedButton.icon(
                  key: SafetyPage.reportNavButtonKey,
                  onPressed: () => unawaited(
                    _pushAndResetFeedback(context, ref, AppRoutes.report),
                  ),
                  icon: const Icon(Icons.edit_note_rounded),
                  label: Text(l10n.safetyHubReportAction),
                ),
              ),
              const SizedBox(height: 16),
              SafetySectionCard(
                title: l10n.safetyHubBlockedTitle,
                subtitle: l10n.safetyHubBlockedSubtitle,
                trailing: const Icon(
                  Icons.block_rounded,
                  color: OanyehColors.bordeaux,
                ),
                child: OutlinedButton.icon(
                  key: SafetyPage.blockedNavButtonKey,
                  onPressed: () => unawaited(
                    _pushAndResetFeedback(
                      context,
                      ref,
                      AppRoutes.blockedUsers,
                    ),
                  ),
                  icon: const Icon(Icons.people_outline_rounded),
                  label: Text(l10n.safetyHubBlockedAction),
                ),
              ),
              const SizedBox(height: 16),
              SafetyExportCard(
                isExporting: safetyState.isExportingData,
                exportedData: safetyState.exportedData,
                onExport: () async {
                  await notifier.exportMyData();
                },
              ),
              const SizedBox(height: 16),
              SafetySectionCard(
                title: l10n.safetyHubConsentsTitle,
                subtitle: l10n.safetyHubConsentsSubtitle,
                trailing: const Icon(
                  Icons.verified_user_outlined,
                  color: OanyehColors.bordeaux,
                ),
                child: OutlinedButton.icon(
                  key: SafetyPage.consentsNavButtonKey,
                  onPressed: () => unawaited(
                    _pushAndResetFeedback(context, ref, AppRoutes.consents),
                  ),
                  icon: const Icon(Icons.shield_outlined),
                  label: Text(l10n.safetyHubConsentsAction),
                ),
              ),
              const SizedBox(height: 16),
              SafetySectionCard(
                title: l10n.safetyHubDangerTitle,
                subtitle: l10n.safetyHubDangerSubtitle,
                isDanger: true,
                trailing: const Icon(
                  Icons.delete_forever_outlined,
                  color: OanyehColors.rubis,
                ),
                child: OutlinedButton.icon(
                  key: SafetyPage.deleteNavButtonKey,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: OanyehColors.rubis,
                    side: const BorderSide(
                      color: OanyehColors.rubis,
                      width: 1.25,
                    ),
                  ),
                  onPressed: () => unawaited(
                    _pushAndResetFeedback(
                      context,
                      ref,
                      AppRoutes.deleteAccount,
                    ),
                  ),
                  icon: const Icon(Icons.warning_amber_rounded),
                  label: Text(l10n.safetyHubDangerAction),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
