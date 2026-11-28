import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/delete_account_input.dart';
import '../../domain/entities/safety_policy.dart';
import '../providers/safety_notifier.dart';
import '../widgets/safety_feedback_banner.dart';
import '../widgets/safety_section_card.dart';

/// Permanent account deletion screen (`POST /api/v1/safety/account/delete`)
/// enforcing double confirmation (`"SUPPRIMER"` + current password) and local session purge (R4).
class DeleteAccountPage extends ConsumerStatefulWidget {
  const DeleteAccountPage({super.key});

  static const Key passwordFieldKey = Key('safety_delete_password_field');
  static const Key passwordToggleKey = Key('safety_delete_password_toggle');
  static const Key keywordFieldKey = Key('safety_delete_keyword_field');
  static const Key submitButtonKey = Key('safety_delete_submit_button');

  @override
  ConsumerState<DeleteAccountPage> createState() => _DeleteAccountPageState();
}

class _DeleteAccountPageState extends ConsumerState<DeleteAccountPage> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _keywordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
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
    _passwordController.dispose();
    _keywordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final notifier = ref.read(safetyNotifierProvider.notifier);
    notifier.clearFeedback();

    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final deleted = await notifier.deleteAccount(
      DeleteAccountInput(
        currentPassword: _passwordController.text,
        confirmationText: _keywordController.text.trim(),
      ),
    );

    if (deleted && mounted) {
      context.go(AppRoutes.login);
    }
  }

  String _resolveErrorMessage(AppFailure failure, AppLocalizations l10n) {
    if (failure is ApiFailure && failure.code == ApiErrorCode.unauthorized) {
      return l10n.safetyDeleteWrongPasswordError;
    }
    return failure.toLocalizedMessage(l10n);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final safetyState = ref.watch(safetyNotifierProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.safetyDeleteTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SafetySectionCard(
                  title: l10n.safetyDeleteWarningTitle,
                  isDanger: true,
                  trailing: const Icon(
                    Icons.warning_amber_rounded,
                    color: OanyehColors.rubis,
                  ),
                  child: Text(
                    l10n.safetyDeleteWarningBody,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.nuit,
                    ),
                  ),
                ),
                if (safetyState.deleteFailure != null) ...<Widget>[
                  const SizedBox(height: 16),
                  SafetyFeedbackBanner(
                    message:
                        _resolveErrorMessage(safetyState.deleteFailure!, l10n),
                    tone: SafetyBannerTone.error,
                  ),
                ],
                if (safetyState.accountDeleted) ...<Widget>[
                  const SizedBox(height: 16),
                  SafetyFeedbackBanner(
                    message: l10n.safetyDeleteSuccessBanner,
                    tone: SafetyBannerTone.success,
                  ),
                ],
                const SizedBox(height: 16),
                SafetySectionCard(
                  title: l10n.safetyDeleteConfirmSection,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      TextFormField(
                        key: DeleteAccountPage.passwordFieldKey,
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.safetyDeletePasswordLabel,
                          hintText: l10n.safetyDeletePasswordHint,
                          suffixIcon: IconButton(
                            key: DeleteAccountPage.passwordToggleKey,
                            tooltip: _obscurePassword
                                ? l10n.safetyDeleteShowPassword
                                : l10n.safetyDeleteHidePassword,
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                            ),
                          ),
                        ),
                        validator: (String? value) {
                          if (SafetyPolicy.validateDeletePassword(
                                value ?? '',
                              ) ==
                              SafetyValidationIssue.deletePasswordRequired) {
                            return l10n.safetyDeleteValidationPasswordRequired;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        key: DeleteAccountPage.keywordFieldKey,
                        controller: _keywordController,
                        textCapitalization: TextCapitalization.characters,
                        decoration: InputDecoration(
                          labelText: l10n.safetyDeleteKeywordLabel,
                          hintText: l10n.safetyDeleteKeywordHint,
                          helperText: l10n.safetyDeleteKeywordHelper,
                        ),
                        validator: (String? value) {
                          if (SafetyPolicy.validateDeleteConfirmation(
                                value ?? '',
                              ) ==
                              SafetyValidationIssue
                                  .deleteConfirmationMismatch) {
                            return l10n.safetyDeleteValidationKeywordMismatch;
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                OanyehButton(
                  key: DeleteAccountPage.submitButtonKey,
                  label: l10n.safetyDeleteSubmitButton,
                  isLoading: safetyState.isDeletingAccount,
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
}
