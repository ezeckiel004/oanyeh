import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/report_entities.dart';
import '../../domain/entities/safety_enums.dart';
import '../../domain/entities/safety_policy.dart';
import '../providers/safety_notifier.dart';
import '../widgets/safety_feedback_banner.dart';
import '../widgets/safety_section_card.dart';

/// Optional route arguments passed when navigating to `/safety/report` from another feature.
class ReportTargetArgs {
  const ReportTargetArgs({
    this.reportedUserId,
    this.reportedDisplayName,
    this.contextType = ReportContextTypeOption.profile,
    this.contextId,
  });

  final String? reportedUserId;
  final String? reportedDisplayName;
  final ReportContextTypeOption contextType;
  final String? contextId;
}

/// Safety reporting form (`POST /api/v1/safety/reports`) with optional auto-block.
class ReportPage extends ConsumerStatefulWidget {
  const ReportPage({this.initialTarget, super.key});

  final ReportTargetArgs? initialTarget;

  static const Key userIdFieldKey = Key('safety_report_user_id_field');
  static const Key contextIdFieldKey = Key('safety_report_context_id_field');
  static const Key detailsFieldKey = Key('safety_report_details_field');
  static const Key alsoBlockSwitchKey = Key('safety_report_also_block_switch');
  static const Key submitButtonKey = Key('safety_report_submit_button');

  static Key contextChipKey(ReportContextTypeOption type) =>
      Key('safety_report_context_${type.wireName}');

  static Key reasonTileKey(ReportReasonOption reason) =>
      Key('safety_report_reason_${reason.wireName}');

  @override
  ConsumerState<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends ConsumerState<ReportPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _userIdController;
  late final TextEditingController _contextIdController;
  final _detailsController = TextEditingController();

  late ReportContextTypeOption _contextType;
  ReportReasonOption _reason = ReportReasonOption.harassment;
  bool _alsoBlock = true;

  @override
  void initState() {
    super.initState();
    _userIdController = TextEditingController(
      text: widget.initialTarget?.reportedUserId ?? '',
    );
    _contextType =
        widget.initialTarget?.contextType ?? ReportContextTypeOption.profile;
    if (_contextType == ReportContextTypeOption.unknown) {
      _contextType = ReportContextTypeOption.profile;
    }
    _contextIdController = TextEditingController(
      text: _contextType == ReportContextTypeOption.profile
          ? ''
          : (widget.initialTarget?.contextId ?? ''),
    );
    unawaited(
      Future<void>.microtask(() {
        if (mounted) {
          ref.read(safetyNotifierProvider.notifier).clearFeedback();
        }
      }),
    );
  }

  @override
  void dispose() {
    _userIdController.dispose();
    _contextIdController.dispose();
    _detailsController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    ref.read(safetyNotifierProvider.notifier).clearFeedback();
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final trimmedDetails = _detailsController.text.trim();
    final trimmedContextId = _contextIdController.text.trim();
    final effectiveContextId =
        _contextType == ReportContextTypeOption.profile ||
                trimmedContextId.isEmpty
            ? null
            : trimmedContextId;

    await ref.read(safetyNotifierProvider.notifier).submitReport(
          CreateReportInput(
            reportedUserId: _userIdController.text.trim(),
            contextType: _contextType,
            contextId: effectiveContextId,
            reason: _reason,
            details: trimmedDetails.isEmpty ? null : trimmedDetails,
            alsoBlock: _alsoBlock,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final safetyState = ref.watch(safetyNotifierProvider);
    final targetDisplayName = widget.initialTarget?.reportedDisplayName;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.safetyReportTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.safetyReportSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.bordeaux,
                  ),
                ),
                if (safetyState.reportFailure != null) ...<Widget>[
                  const SizedBox(height: 16),
                  SafetyFeedbackBanner(
                    message:
                        safetyState.reportFailure!.toLocalizedMessage(l10n),
                    tone: SafetyBannerTone.error,
                  ),
                ],
                if (safetyState.feedback == SafetyFeedback.reportCreated &&
                    safetyState.lastCreatedReport != null) ...<Widget>[
                  const SizedBox(height: 16),
                  SafetyFeedbackBanner(
                    message: l10n.safetyReportSuccessTitle,
                    subtitle: _buildSuccessSubtitle(
                      l10n,
                      safetyState.lastCreatedReport!,
                    ),
                    tone: SafetyBannerTone.success,
                  ),
                ],
                const SizedBox(height: 18),
                SafetySectionCard(
                  title: l10n.safetyReportTargetSection,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      if (targetDisplayName != null &&
                          targetDisplayName.trim().isNotEmpty) ...<Widget>[
                        SafetyFeedbackBanner(
                          message: l10n.safetyReportTargetPrefilledLabel(
                            targetDisplayName.trim(),
                          ),
                          tone: SafetyBannerTone.info,
                        ),
                        const SizedBox(height: 12),
                      ],
                      TextFormField(
                        key: ReportPage.userIdFieldKey,
                        controller: _userIdController,
                        decoration: InputDecoration(
                          labelText: l10n.safetyReportUserIdLabel,
                          hintText: l10n.safetyReportUserIdHint,
                        ),
                        validator: (String? value) {
                          return switch (
                              SafetyPolicy.validateReportedUserId(value ?? '')) {
                            SafetyValidationIssue.reportedUserIdRequired =>
                              l10n.safetyValidationUserIdRequired,
                            SafetyValidationIssue.reportedUserIdInvalid =>
                              l10n.safetyValidationUserIdInvalid,
                            _ => null,
                          };
                        },
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.safetyReportContextTypeLabel,
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <ReportContextTypeOption>[
                          ReportContextTypeOption.profile,
                          ReportContextTypeOption.chatMessage,
                          ReportContextTypeOption.journeyAnswer,
                        ].map((ReportContextTypeOption type) {
                          final selected = _contextType == type;
                          return ChoiceChip(
                            key: ReportPage.contextChipKey(type),
                            label: Text(_contextLabel(l10n, type)),
                            selected: selected,
                            selectedColor: OanyehColors.rubis,
                            labelStyle: theme.textTheme.bodyMedium?.copyWith(
                              color: selected
                                  ? OanyehColors.creme
                                  : OanyehColors.nuit,
                              fontWeight:
                                  selected ? FontWeight.w600 : FontWeight.w500,
                            ),
                            onSelected: (_) {
                              setState(() {
                                _contextType = type;
                                if (type == ReportContextTypeOption.profile) {
                                  _contextIdController.clear();
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),
                      if (_contextType !=
                          ReportContextTypeOption.profile) ...<Widget>[
                        const SizedBox(height: 14),
                        TextFormField(
                          key: ReportPage.contextIdFieldKey,
                          controller: _contextIdController,
                          decoration: InputDecoration(
                            labelText: l10n.safetyReportContextIdLabel,
                            hintText: l10n.safetyReportContextIdHint,
                          ),
                          validator: (String? value) {
                            if (SafetyPolicy.validateContextId(value) ==
                                SafetyValidationIssue.contextIdInvalid) {
                              return l10n.safetyValidationContextIdInvalid;
                            }
                            return null;
                          },
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                SafetySectionCard(
                  title: l10n.safetyReportReasonSection,
                  child: RadioGroup<ReportReasonOption>(
                    groupValue: _reason,
                    onChanged: (ReportReasonOption? value) {
                      if (value != null) {
                        setState(() => _reason = value);
                      }
                    },
                    child: Column(
                      children: _selectableReasons.map((
                        ReportReasonOption option,
                      ) {
                        return RadioListTile<ReportReasonOption>(
                          key: ReportPage.reasonTileKey(option),
                          value: option,
                          contentPadding: EdgeInsets.zero,
                          activeColor: OanyehColors.rubis,
                          title: Text(
                            _reasonLabel(l10n, option),
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: OanyehColors.nuit,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SafetySectionCard(
                  title: l10n.safetyReportDetailsSection,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      TextFormField(
                        key: ReportPage.detailsFieldKey,
                        controller: _detailsController,
                        maxLines: 4,
                        maxLength: SafetyPolicy.maxReportDetailsLength,
                        decoration: InputDecoration(
                          labelText: l10n.safetyReportDetailsLabel,
                          hintText: l10n.safetyReportDetailsHint,
                          alignLabelWithHint: true,
                        ),
                        validator: (String? value) {
                          if (SafetyPolicy.validateReportDetails(value) ==
                              SafetyValidationIssue.reportDetailsTooLong) {
                            return l10n.safetyValidationDetailsTooLong;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 8),
                      CheckboxListTile(
                        key: ReportPage.alsoBlockSwitchKey,
                        contentPadding: EdgeInsets.zero,
                        activeColor: OanyehColors.rubis,
                        controlAffinity: ListTileControlAffinity.leading,
                        value: _alsoBlock,
                        onChanged: (bool? value) {
                          setState(() => _alsoBlock = value ?? true);
                        },
                        title: Text(
                          l10n.safetyReportAlsoBlockTitle,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: OanyehColors.nuit,
                          ),
                        ),
                        subtitle: Text(
                          l10n.safetyReportAlsoBlockSubtitle,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: OanyehColors.bordeaux,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                OanyehButton(
                  key: ReportPage.submitButtonKey,
                  label: l10n.safetyReportSubmitButton,
                  isLoading: safetyState.isSubmittingReport,
                  onPressed: _submit,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _buildSuccessSubtitle(AppLocalizations l10n, ReportCreated created) {
    final statusLabel = switch (created.status) {
      ReportStatusValue.open => l10n.safetyReportStatusOpen,
      ReportStatusValue.inReview => l10n.safetyReportStatusInReview,
      ReportStatusValue.resolved => l10n.safetyReportStatusResolved,
      ReportStatusValue.dismissed => l10n.safetyReportStatusDismissed,
      ReportStatusValue.unknown => l10n.safetyReportStatusOpen,
    };
    final base = l10n.safetyReportSuccessBody(created.reportId, statusLabel);
    if (!created.blocked) {
      return base;
    }
    return '$base\n${l10n.safetyReportSuccessBlockedNote}';
  }

  static const List<ReportReasonOption> _selectableReasons = <ReportReasonOption>[
    ReportReasonOption.harassment,
    ReportReasonOption.inappropriateContent,
    ReportReasonOption.underageSuspected,
    ReportReasonOption.spamScam,
    ReportReasonOption.hateSpeech,
    ReportReasonOption.other,
  ];

  String _contextLabel(
    AppLocalizations l10n,
    ReportContextTypeOption contextType,
  ) {
    return switch (contextType) {
      ReportContextTypeOption.profile => l10n.safetyReportContextProfile,
      ReportContextTypeOption.chatMessage =>
        l10n.safetyReportContextChatMessage,
      ReportContextTypeOption.journeyAnswer =>
        l10n.safetyReportContextJourneyAnswer,
      ReportContextTypeOption.unknown => l10n.safetyReportContextProfile,
    };
  }

  String _reasonLabel(AppLocalizations l10n, ReportReasonOption reason) {
    return switch (reason) {
      ReportReasonOption.harassment => l10n.safetyReportReasonHarassment,
      ReportReasonOption.inappropriateContent =>
        l10n.safetyReportReasonInappropriate,
      ReportReasonOption.underageSuspected => l10n.safetyReportReasonUnderage,
      ReportReasonOption.spamScam => l10n.safetyReportReasonSpam,
      ReportReasonOption.hateSpeech => l10n.safetyReportReasonHateSpeech,
      ReportReasonOption.other => l10n.safetyReportReasonOther,
      ReportReasonOption.unknown => l10n.safetyReportReasonOther,
    };
  }
}
