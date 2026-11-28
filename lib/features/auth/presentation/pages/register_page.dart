import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/age_policy.dart';
import '../../domain/entities/auth_input_validators.dart';
import '../../domain/entities/auth_onboarding_selection.dart';
import '../providers/auth_notifier.dart';
import '../widgets/auth_feedback_banner.dart';

/// Account registration page with immediate 18+ age check and RGPD consents (R4).
class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  static const String currentPolicyVersion = '2026-11';

  static const Key emailFieldKey = Key('register_email_field');
  static const Key passwordFieldKey = Key('register_password_field');
  static const Key birthDateFieldKey = Key('register_birthdate_field');
  static const Key phoneFieldKey = Key('register_phone_field');
  static const Key termsCheckboxKey = Key('register_terms_checkbox');
  static const Key privacyCheckboxKey = Key('register_privacy_checkbox');
  static const Key submitButtonKey = Key('register_submit_button');
  static const Key underageBannerKey = Key('register_underage_banner');
  static const Key adultBadgeKey = Key('register_adult_badge');

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _phoneController = TextEditingController();

  bool _obscurePassword = true;
  bool _acceptedTerms = false;
  bool _acceptedPrivacy = false;
  bool _showConsentError = false;
  DateTime? _parsedBirthDate;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _birthDateController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _onBirthDateChanged(String value) {
    setState(() {
      _parsedBirthDate = AgePolicy.parseCalendarDateInput(value);
    });
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now().toUtc();
    final initialDate = _parsedBirthDate ??
        DateTime.utc(now.year - 25, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate.isAfter(now) ? now : initialDate,
      firstDate: DateTime(1900, 1, 1),
      lastDate: DateTime(now.year, now.month, now.day),
      locale: const Locale('fr'),
    );
    if (picked != null && mounted) {
      final formatted = AgePolicy.formatDisplayDate(picked);
      _birthDateController.text = formatted;
      _onBirthDateChanged(formatted);
    }
  }

  Future<void> _showPolicyDialog({
    required String title,
    required String body,
    required String closeLabel,
  }) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: OanyehColors.creme,
          title: Text(title),
          content: Text(body),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(closeLabel),
            ),
          ],
        );
      },
    );
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    ref.read(authNotifierProvider.notifier).clearFeedback();

    final validForm = _formKey.currentState?.validate() ?? false;
    final hasConsents = _acceptedTerms && _acceptedPrivacy;
    if (!hasConsents) {
      setState(() => _showConsentError = true);
    }
    final birthDate = _parsedBirthDate;
    if (!validForm ||
        !hasConsents ||
        birthDate == null ||
        !AgePolicy.isAdult(birthDate)) {
      return;
    }

    final success = await ref.read(authNotifierProvider.notifier).register(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          birthDate: birthDate,
          phoneE164: _phoneController.text.trim().isEmpty
              ? null
              : _phoneController.text.trim(),
          acceptedTermsVersion: RegisterPage.currentPolicyVersion,
          acceptedPrivacyVersion: RegisterPage.currentPolicyVersion,
        );

    if (success && mounted) {
      context.go(AppRoutes.verifyEmail);
    } else if (!success && mounted) {
      final failure = ref.read(authNotifierProvider).failure;
      if (failure != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(failure.toLocalizedMessage(l10n)),
            backgroundColor: OanyehColors.rubis,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final authState = ref.watch(authNotifierProvider);
    final selection = authState.onboardingSelection;

    final parsedBirth = _parsedBirthDate;
    final isUnderageImmediate =
        parsedBirth != null && !AgePolicy.isAdult(parsedBirth);
    final isAdultImmediate =
        parsedBirth != null && AgePolicy.isAdult(parsedBirth);

    final modeLabel = switch (selection.relationshipChoice) {
      InitialRelationshipChoice.seriousDating => l10n.authModeSummaryDating,
      InitialRelationshipChoice.lastingFriendship =>
        l10n.authModeSummaryFriendship,
    };
    final faithLabel = selection.faithQuestionsEnabled
        ? l10n.authModeSummaryWithFaith
        : l10n.authModeSummaryWithoutFaith;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: l10n.commonBack,
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.welcome);
            }
          },
        ),
        title: Text(l10n.appTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: OanyehColors.rose.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: OanyehColors.orDoux.withValues(alpha: 0.65),
                    ),
                  ),
                  child: Text(
                    '$modeLabel • $faithLabel',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: OanyehColors.nuit,
                      letterSpacing: 0.3,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.authRegisterTitle,
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.authRegisterSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.bordeaux,
                  ),
                ),
                if (authState.failure != null) ...<Widget>[
                  const SizedBox(height: 16),
                  AuthFeedbackBanner(
                    message: authState.failure!.toLocalizedMessage(l10n),
                    tone: AuthBannerTone.error,
                  ),
                ],
                const SizedBox(height: 20),
                TextFormField(
                  key: RegisterPage.emailFieldKey,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  decoration: InputDecoration(
                    labelText: l10n.authRegisterEmailLabel,
                    hintText: l10n.authRegisterEmailHint,
                  ),
                  validator: (String? value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return l10n.authValidationEmailRequired;
                    }
                    if (!AuthInputValidators.isValidEmail(trimmed)) {
                      return l10n.authValidationEmailInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  key: RegisterPage.passwordFieldKey,
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.authRegisterPasswordLabel,
                    hintText: l10n.authRegisterPasswordHint,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                      tooltip: _obscurePassword
                          ? l10n.authShowPassword
                          : l10n.authHidePassword,
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                  ),
                  validator: (String? value) {
                    final raw = value ?? '';
                    if (raw.isEmpty) {
                      return l10n.authValidationPasswordRequired;
                    }
                    if (raw.length < 10) {
                      return l10n.authValidationPasswordMinLength;
                    }
                    if (raw.length > 128) {
                      return l10n.authValidationPasswordMaxLength;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  key: RegisterPage.birthDateFieldKey,
                  controller: _birthDateController,
                  keyboardType: TextInputType.datetime,
                  textInputAction: TextInputAction.next,
                  onChanged: _onBirthDateChanged,
                  decoration: InputDecoration(
                    labelText: l10n.authRegisterBirthDateLabel,
                    hintText: l10n.authRegisterBirthDateHint,
                    suffixIcon: IconButton(
                      onPressed: _pickBirthDate,
                      tooltip: l10n.authRegisterBirthDatePickerTooltip,
                      icon: const Icon(Icons.calendar_today_outlined),
                    ),
                  ),
                  validator: (String? value) {
                    final raw = value?.trim() ?? '';
                    if (raw.isEmpty) {
                      return l10n.authValidationBirthDateRequired;
                    }
                    final parsed = AgePolicy.parseCalendarDateInput(raw);
                    if (parsed == null) {
                      return l10n.authValidationBirthDateInvalid;
                    }
                    if (!AgePolicy.isAdult(parsed)) {
                      return l10n.authRegisterUnderageImmediate;
                    }
                    return null;
                  },
                ),
                if (isUnderageImmediate) ...<Widget>[
                  const SizedBox(height: 10),
                  AuthFeedbackBanner(
                    key: RegisterPage.underageBannerKey,
                    message: l10n.authRegisterUnderageImmediate,
                    tone: AuthBannerTone.error,
                  ),
                ] else if (isAdultImmediate) ...<Widget>[
                  const SizedBox(height: 10),
                  AuthFeedbackBanner(
                    key: RegisterPage.adultBadgeKey,
                    message: l10n.authRegisterAdultVerified,
                    tone: AuthBannerTone.success,
                  ),
                ],
                const SizedBox(height: 14),
                TextFormField(
                  key: RegisterPage.phoneFieldKey,
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.done,
                  decoration: InputDecoration(
                    labelText: l10n.authRegisterPhoneLabel,
                    hintText: l10n.authRegisterPhoneHint,
                    helperText: l10n.authRegisterPhoneHelper,
                    helperMaxLines: 2,
                  ),
                  validator: (String? value) {
                    final trimmed = value?.trim() ?? '';
                    if (!AuthInputValidators.isValidOptionalPhoneE164(trimmed)) {
                      return l10n.authValidationPhoneInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                _ConsentCheckboxTile(
                  checkboxKey: RegisterPage.termsCheckboxKey,
                  value: _acceptedTerms,
                  label: l10n.authRegisterTermsAccept,
                  readLabel: l10n.authRegisterReadPolicy,
                  onChanged: (bool value) {
                    setState(() {
                      _acceptedTerms = value;
                      if (_acceptedTerms && _acceptedPrivacy) {
                        _showConsentError = false;
                      }
                    });
                  },
                  onReadPressed: () => _showPolicyDialog(
                    title: l10n.authRegisterTermsTitle,
                    body: l10n.authRegisterTermsBody,
                    closeLabel: l10n.authRegisterPolicyClose,
                  ),
                ),
                const SizedBox(height: 8),
                _ConsentCheckboxTile(
                  checkboxKey: RegisterPage.privacyCheckboxKey,
                  value: _acceptedPrivacy,
                  label: l10n.authRegisterPrivacyAccept,
                  readLabel: l10n.authRegisterReadPolicy,
                  onChanged: (bool value) {
                    setState(() {
                      _acceptedPrivacy = value;
                      if (_acceptedTerms && _acceptedPrivacy) {
                        _showConsentError = false;
                      }
                    });
                  },
                  onReadPressed: () => _showPolicyDialog(
                    title: l10n.authRegisterPrivacyTitle,
                    body: l10n.authRegisterPrivacyBody,
                    closeLabel: l10n.authRegisterPolicyClose,
                  ),
                ),
                if (_showConsentError) ...<Widget>[
                  const SizedBox(height: 8),
                  Text(
                    l10n.authRegisterConsentMissing,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.rubis,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                OanyehButton(
                  key: RegisterPage.submitButtonKey,
                  label: l10n.authRegisterSubmit,
                  isLoading: authState.isLoading,
                  onPressed: isUnderageImmediate ? null : _submit,
                ),
                const SizedBox(height: 12),
                Center(
                  child: TextButton(
                    onPressed: () => context.go(AppRoutes.login),
                    child: Text(l10n.authRegisterAlreadyHaveAccount),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ConsentCheckboxTile extends StatelessWidget {
  const _ConsentCheckboxTile({
    required this.checkboxKey,
    required this.value,
    required this.label,
    required this.readLabel,
    required this.onChanged,
    required this.onReadPressed,
  });

  final Key checkboxKey;
  final bool value;
  final String label;
  final String readLabel;
  final ValueChanged<bool> onChanged;
  final VoidCallback onReadPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Checkbox(
          key: checkboxKey,
          value: value,
          activeColor: OanyehColors.rubis,
          onChanged: (bool? next) => onChanged(next ?? false),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                GestureDetector(
                  onTap: () => onChanged(!value),
                  child: Text(
                    label,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.nuit,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: onReadPressed,
                  child: Text(
                    readLabel,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: OanyehColors.rubis,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
