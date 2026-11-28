import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/user_data_export.dart';
import 'safety_feedback_banner.dart';
import 'safety_section_card.dart';

/// Card allowing the user to request, preview, and copy their RGPD JSON export (R1 & R4).
class SafetyExportCard extends StatefulWidget {
  const SafetyExportCard({
    required this.isExporting,
    required this.onExport,
    this.exportedData,
    super.key,
  });

  final bool isExporting;
  final UserDataExport? exportedData;
  final Future<void> Function() onExport;

  static const Key exportButtonKey = Key('safety_export_button');
  static const Key copyJsonButtonKey = Key('safety_export_copy_button');
  static const Key jsonPreviewKey = Key('safety_export_json_preview');

  @override
  State<SafetyExportCard> createState() => _SafetyExportCardState();
}

class _SafetyExportCardState extends State<SafetyExportCard> {
  bool _copied = false;

  Future<void> _copyJson(String jsonText) async {
    await Clipboard.setData(ClipboardData(text: jsonText));
    if (mounted) {
      setState(() => _copied = true);
    }
  }

  @override
  void didUpdateWidget(covariant SafetyExportCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.exportedData != widget.exportedData) {
      _copied = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final archive = widget.exportedData;

    return SafetySectionCard(
      title: l10n.safetyExportTitle,
      subtitle: l10n.safetyExportSubtitle,
      trailing: const Icon(
        Icons.download_for_offline_outlined,
        color: OanyehColors.bordeaux,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SafetyFeedbackBanner(
            message: l10n.safetyExportR1Notice,
            tone: SafetyBannerTone.info,
          ),
          const SizedBox(height: 14),
          OanyehButton(
            key: SafetyExportCard.exportButtonKey,
            label: archive == null
                ? l10n.safetyExportButton
                : l10n.safetyExportRefreshButton,
            isLoading: widget.isExporting,
            icon: const Icon(Icons.data_object_rounded, size: 18),
            onPressed: widget.onExport,
          ),
          if (archive != null) ...<Widget>[
            const SizedBox(height: 16),
            _buildArchiveSummary(l10n, theme, archive),
            const SizedBox(height: 12),
            Text(
              l10n.safetyExportJsonPreviewLabel,
              style: theme.textTheme.titleSmall?.copyWith(
                color: OanyehColors.nuit,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxHeight: 220),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: OanyehColors.nuit,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: OanyehColors.orDoux, width: 0.8),
              ),
              child: SingleChildScrollView(
                child: SelectableText(
                  archive.toPrettyJson(),
                  key: SafetyExportCard.jsonPreviewKey,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: OanyehColors.creme,
                    fontFamily: 'monospace',
                    height: 1.4,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              key: SafetyExportCard.copyJsonButtonKey,
              onPressed: () => _copyJson(archive.toPrettyJson()),
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: Text(l10n.safetyExportCopyButton),
            ),
            if (_copied) ...<Widget>[
              const SizedBox(height: 10),
              SafetyFeedbackBanner(
                message: l10n.safetyExportCopiedBanner,
                tone: SafetyBannerTone.success,
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _buildArchiveSummary(
    AppLocalizations l10n,
    ThemeData theme,
    UserDataExport archive,
  ) {
    final formattedDate =
        archive.exportedAt.toUtc().toIso8601String().split('T').first;
    final profileSummary = archive.profile != null
        ? l10n.safetyExportSummaryProfile(archive.profile!.displayName)
        : l10n.safetyExportSummaryNoProfile;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: OanyehColors.creme,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: OanyehColors.rose),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            l10n.safetyExportGeneratedAt(formattedDate),
            style: theme.textTheme.labelMedium?.copyWith(
              color: OanyehColors.bordeaux,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l10n.safetyExportSummaryAccount(archive.account.email),
            style: theme.textTheme.bodySmall,
          ),
          Text(profileSummary, style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: <Widget>[
              _SummaryChip(
                label: l10n.safetyExportSummaryConsents(
                  archive.consents.length,
                ),
              ),
              _SummaryChip(
                label: l10n.safetyExportSummaryOwnAnswers(
                  archive.ownAnswers.length,
                ),
              ),
              _SummaryChip(
                label: l10n.safetyExportSummaryOwnMessages(
                  archive.ownMessages.length,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: OanyehColors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: OanyehColors.orDoux),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: OanyehColors.nuit,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
