import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../core/error/app_failure.dart';
import '../../../../core/error/app_failure_l10n.dart';
import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/auth_input_validators.dart';
import '../providers/auth_notifier.dart';
import '../widgets/auth_feedback_banner.dart';

/// Email-only 6-digit OTP verification screen (D4 — no SMS OTP flow).
class VerifyEmailPage extends ConsumerStatefulWidget {
  const VerifyEmailPage({this.initialEmail, super.key});

  final String? initialEmail;

  static const Key emailFieldKey = Key('verify_email_field');
  static const Key otpFieldKey = Key('verify_otp_field');
  static const Key submitButtonKey = Key('verify_submit_button');
  static const Key resendButtonKey = Key('verify_resend_button');

  @override
  ConsumerState<VerifyEmailPage> createState() => _VerifyEmailPageState();
}

class _VerifyEmailPageState extends ConsumerState<VerifyEmailPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  final _codeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final pendingEmail =
        ref.read(authNotifierProvider).pendingRegistration?.email;
    final resolvedEmail =
        (widget.initialEmail != null && widget.initialEmail!.isNotEmpty)
            ? widget.initialEmail!
            : (pendingEmail ?? '');
    _emailController = TextEditingController(text: resolvedEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final success = await ref
        .read(authNotifierProvider.notifier)
        .verifyEmailOtp(
          email: _emailController.text.trim(),
          code: _codeController.text.trim(),
        );

    if (success && mounted) {
      final session = ref.read(authNotifierProvider).session;
      final destination = (session?.user.hasCompletedProfile ?? false)
          ? AppRoutes.discovery
          : AppRoutes.profileSetup;
      context.go(destination);
    }
  }

  Future<void> _resend() async {
    final l10n = AppLocalizations.of(context);
    final email = _emailController.text.trim();
    if (email.isEmpty || !AuthInputValidators.isValidEmail(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.authValidationEmailInvalid),
          backgroundColor: OanyehColors.rubis,
        ),
      );
      return;
    }
    await ref
        .read(authNotifierProvider.notifier)
        .resendEmailVerification(email: email);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final authState = ref.watch(authNotifierProvider);
    final knownEmail = _emailController.text.trim();
    final failure = authState.failure;
    final errorMessage = failure == null
        ? null
        : (failure is ApiFailure && failure.code == ApiErrorCode.unauthorized)
            ? l10n.authVerifyInvalidCode
            : failure.toLocalizedMessage(l10n);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: l10n.commonBack,
          onPressed: () {
            ref.read(authNotifierProvider.notifier).clearFeedback();
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.register);
            }
          },
        ),
        title: Text(l10n.appTitle),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: OanyehColors.bordeaux.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: OanyehColors.orDoux,
                      width: 1.2,
                    ),
                  ),
                  child: const Icon(
                    Icons.mark_email_read_outlined,
                    color: OanyehColors.bordeaux,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  l10n.authVerifyTitle,
                  style: theme.textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  knownEmail.isNotEmpty
                      ? l10n.authVerifySubtitleWithEmail(knownEmail)
                      : l10n.authVerifySubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: OanyehColors.bordeaux,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.authVerifyEmailOnlyNote,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: OanyehColors.nuit.withValues(alpha: 0.72),
                  ),
                ),
                if (errorMessage != null) ...<Widget>[
                  const SizedBox(height: 16),
                  AuthFeedbackBanner(
                    message: errorMessage,
                    tone: AuthBannerTone.error,
                  ),
                ],
                if (authState.otpResentSuccess) ...<Widget>[
                  const SizedBox(height: 16),
                  AuthFeedbackBanner(
                    message: l10n.authVerifyResentSuccess,
                    tone: AuthBannerTone.success,
                  ),
                ],
                const SizedBox(height: 22),
                TextFormField(
                  key: VerifyEmailPage.emailFieldKey,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  onChanged: (_) => setState(() {}),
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
                const SizedBox(height: 16),
                TextFormField(
                  key: VerifyEmailPage.otpFieldKey,
                  controller: _codeController,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 6,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(6),
                  ],
                  style: theme.textTheme.headlineMedium?.copyWith(
                    letterSpacing: 10,
                    color: OanyehColors.nuit,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.authVerifyCodeLabel,
                    hintText: l10n.authVerifyCodeHint,
                    counterText: '',
                  ),
                  validator: (String? value) {
                    final trimmed = value?.trim() ?? '';
                    if (trimmed.isEmpty) {
                      return l10n.authValidationOtpRequired;
                    }
                    if (!AuthInputValidators.isValidOtpCode(trimmed)) {
                      return l10n.authValidationOtpLength;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                OanyehButton(
                  key: VerifyEmailPage.submitButtonKey,
                  label: l10n.authVerifySubmit,
                  isLoading: authState.isLoading,
                  onPressed: _submit,
                ),
                const SizedBox(height: 12),
                Center(
                  child: TextButton(
                    key: VerifyEmailPage.resendButtonKey,
                    onPressed: authState.isResendingOtp ? null : _resend,
                    child: Text(
                      authState.isResendingOtp
                          ? l10n.authVerifyResending
                          : l10n.authVerifyResend,
                    ),
                  ),
                ),
                Center(
                  child: TextButton(
                    onPressed: () {
                      ref.read(authNotifierProvider.notifier).clearFeedback();
                      context.go(AppRoutes.login);
                    },
                    child: Text(l10n.authVerifyBackToLogin),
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
